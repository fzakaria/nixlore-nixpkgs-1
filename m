From: "ashish0kumar" <ashish0kumar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mufetch: init at 0.1.1
Date: Tue, 01 Jul 2025 10:29:41 +0000
Message-ID: <421425.rc2177162520@nixpkgs.nixlore.dev>
In-Reply-To: <421425.rc2177076106@nixpkgs.nixlore.dev>
References: <421425@nixpkgs.nixlore.dev> <421425.rc2177076106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421425#discussion_r2177162520
X-GitHub-Login: ashish0kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mufetch/package.nix b/pkgs/by-name/mu/mufetch/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-aXSNM6z/U+2t0aGtr5MIjTb7huAQY/yRf6Oc1udLJYI=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/ashish0kumar/mufetch/cmd.version=${finalAttrs.version}"

Thanks, it works now :)
