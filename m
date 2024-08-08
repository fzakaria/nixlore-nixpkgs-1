From: "Builditluc" <Builditluc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 34
Date: Thu, 08 Aug 2024 02:50:45 +0000
Message-ID: <332505.rc1708478106@nixpkgs.nixlore.dev>
In-Reply-To: <332505.rc1708295156@nixpkgs.nixlore.dev>
References: <332505@nixpkgs.nixlore.dev> <332505.rc1708295156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332505#discussion_r1708478106
X-GitHub-Login: Builditluc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-TQcxzfiqKeCQZUKLHnPjBa/0WsYJhER3fmr4cRGFknw=";
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-X github.com/codecrafters-io/cli/internal/utils.Version=${version}"
> +    "-X github.com/codecrafters-io/cli/internal/utils.Commit=${commit}"

EDIT: manually added the ldflag using `preBuild`, which works!
