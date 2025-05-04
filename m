From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stardust-xr-atmosphere: switch to versionCheckHook
Date: Sun, 04 May 2025 22:25:43 +0000
Message-ID: <368987.c2849472005@nixpkgs.nixlore.dev>
In-Reply-To: <368987@nixpkgs.nixlore.dev>
References: <368987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368987#issuecomment-2849472005
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       error: undefined variable 'meta'
       at /home/pbsds/.cache/nixpkgs-review/pr-368987-1/nixpkgs/pkgs/by-name/st/stardust-xr-atmosphere/package.nix:27:53:
           26|   doInstallCheck = true;
           27|   versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
             |                                                     ^
           28|
```
