From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cmp-ctags: init at 2023-05-16
Date: Tue, 08 Oct 2024 11:37:11 +0000
Message-ID: <347272.rc1791711340@nixpkgs.nixlore.dev>
In-Reply-To: <347272.patch.ad74ee532e91@nixpkgs.nixlore.dev>
References: <347272@nixpkgs.nixlore.dev> <347272.patch.ad74ee532e91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347272#discussion_r1791711340
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1757,6 +1757,17 @@ final: prev:
> [...]
> +      repo = "cmp-ctags";
> +      rev = "8d9ddae9ea20c303bdc0888b663c0459b0dc72c2";
> +      sha256 = "1bm2fgl1k2b2sk3dv317ay7ddzbzy2dyiwb8xf1ihpx53853cw8b";
> +    };
> +    meta.homepage = "https://github.com/delphinus/cmp-ctags/";
> +  };
>    cmp-dap = buildVimPlugin {
>      pname = "cmp-dap";

There should be a space between `cmp-ctags` and `cmp-dap`:

```suggestion
    meta.homepage = "https://github.com/delphinus/cmp-ctags/";
  };
  
  cmp-dap = buildVimPlugin {
    pname = "cmp-dap";
```
