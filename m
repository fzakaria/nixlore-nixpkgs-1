From: "bricked-dev" <bricked-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMozillaMach: add release passthru
Date: Sun, 06 Jul 2025 14:41:39 +0000
Message-ID: <422944.c3041841674@nixpkgs.nixlore.dev>
In-Reply-To: <422944@nixpkgs.nixlore.dev>
References: <422944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422944#issuecomment-3041841674
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand [this](https://github.com/NixOS/nixpkgs/actions/runs/16100036201/job/45427987852?pr=422944#step:5:607) build error:

```console
       >        error: attribute 'version' missing
       >        at /nix/store/wh16bfiml8j74hq1yzdgb1pfnagpk2ad-source/pkgs/applications/networking/browsers/librewolf/default.nix:22:5:
       >            21|     packageVersion
       >            22|     version
       >              |     ^
       >            23|     extraConfigureFlags
```

The referenced code is here:
https://github.com/NixOS/nixpkgs/blob/9fde94ef12d4f7653281fdfe5f356bf243fca84e/pkgs/applications/networking/browsers/librewolf/default.nix#L20-L22

The version attribute should be defined here:
https://github.com/NixOS/nixpkgs/blob/9fde94ef12d4f7653281fdfe5f356bf243fca84e/pkgs/applications/networking/browsers/librewolf/src.nix#L11
