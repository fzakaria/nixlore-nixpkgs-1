From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spicedb-zed: 0.27.0 -> 0.30.2
Date: Mon, 05 May 2025 20:51:49 +0000
Message-ID: <404447.rc2074173627@nixpkgs.nixlore.dev>
In-Reply-To: <404447.patch.b09bc4708a13@nixpkgs.nixlore.dev>
References: <404447@nixpkgs.nixlore.dev> <404447.patch.b09bc4708a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404447#discussion_r2074173627
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/spicedb/zed.nix b/pkgs/servers/spicedb/zed.nix
> @@ -6,20 +6,22 @@
> [...]
>  
> -  vendorHash = "sha256-GxKMY9Uh8o2Gfz3wJ1xKckkfSl5BU08hUPTH9Hrw6y8=";
> +  vendorHash = "sha256-2AkknaufRhv79c9WQtcW5oSwMptkR+FB+1/OJazyGSM=";
>  
> -  ldflags = [
> -    "-X 'github.com/jzelinskie/cobrautil/v2.Version=${src.rev}'"
> -  ];
> +  ldflags = [ "-X 'github.com/jzelinskie/cobrautil/v2.Version=${src.rev}'" ];

this seemed to happen automatically with `nix run nixpkgs#nixfmt-rfc-style .`
