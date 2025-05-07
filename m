From: "malmeloo" <malmeloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deskthing: init at 0.10.3
Date: Wed, 07 May 2025 17:39:59 +0000
Message-ID: <372690.c2859544177@nixpkgs.nixlore.dev>
In-Reply-To: <372690@nixpkgs.nixlore.dev>
References: <372690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372690#issuecomment-2859544177
X-GitHub-Login: malmeloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this package needs `vips` in order to properly display images on the DeskThing. The following appears to fix that:

```nix
extraPkgs = pkgs: with pkgs; [
  vips
];
```

Adding a .desktop file would probably also be a good idea.
