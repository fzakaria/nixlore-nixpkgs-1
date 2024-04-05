From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm: add updateScript
Date: Fri, 05 Apr 2024 15:35:58 +0000
Message-ID: <298803.c2040112298@nixpkgs.nixlore.dev>
In-Reply-To: <298803@nixpkgs.nixlore.dev>
References: <298803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298803#issuecomment-2040112298
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wineee try this instead:
```
nix-shell maintainers/scripts/update.nix --argstr package dwm
```
