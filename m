From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: init darwin at 7.5.1
Date: Thu, 08 Feb 2024 10:27:49 +0000
Message-ID: <286188.c1933777625@nixpkgs.nixlore.dev>
In-Reply-To: <286188@nixpkgs.nixlore.dev>
References: <286188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286188#issuecomment-1933777625
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test the update script by first installing `nix-update` and than running this command from the root of the repository:

```
$ nix-update --use-update-script --build --commit signal-desktop
```

Let me know if this works for you and than I can merge this PR.
