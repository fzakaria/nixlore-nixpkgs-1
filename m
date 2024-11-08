From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rip2: init at 0.9.0
Date: Fri, 08 Nov 2024 02:25:22 +0000
Message-ID: <353742.rc1833615029@nixpkgs.nixlore.dev>
In-Reply-To: <353742.patch.9aa30e6dd110@nixpkgs.nixlore.dev>
References: <353742@nixpkgs.nixlore.dev> <353742.patch.9aa30e6dd110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353742#discussion_r1833615029
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rip2/package.nix b/pkgs/by-name/ri/rip2/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-l6rbeiyIsr1csBcp+428TpQYSs9RvfJutGoL/wtSGR8=";
> +
> +  # TODO: Unsure why this test fails, but not a major issue so
> +  #       skipping for now.
> +  checkFlags = [ "--skip=test_filetypes::file_type_3___fifo__" ];
> +

Would be good to add https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
