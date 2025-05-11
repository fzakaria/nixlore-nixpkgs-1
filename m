From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaymsg_workspace: init at 0.1.1
Date: Sun, 11 May 2025 16:33:04 +0000
Message-ID: <406209.rc2083567884@nixpkgs.nixlore.dev>
In-Reply-To: <406209.patch.bc21031be351@nixpkgs.nixlore.dev>
References: <406209@nixpkgs.nixlore.dev> <406209.patch.bc21031be351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406209#discussion_r2083567884
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaymsg_workspace/package.nix b/pkgs/by-name/sw/swaymsg_workspace/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "berezowski";
> +    repo = "swaymsg_workspace";
> +    rev = version;
> +    hash = "sha256-yP8YRcedK4O0tJBeWUqAlsGWwrWWY5QjIYHk+aD/rVc=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-7UiRJ5nPHK2z00EmyIvmj39zYN1I2VVbpcE0R0j3oIY=";

```suggestion
  cargoHash = "sha256-7UiRJ5nPHK2z00EmyIvmj39zYN1I2VVbpcE0R0j3oIY=";
  
  passthru.updateScript = nix-update-script { };
```
