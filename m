From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infrastructure-agent: init at 1.57.2
Date: Tue, 05 Nov 2024 18:12:06 +0000
Message-ID: <350792.rc1829807338@nixpkgs.nixlore.dev>
In-Reply-To: <350792.rc1829781122@nixpkgs.nixlore.dev>
References: <350792@nixpkgs.nixlore.dev> <350792.rc1829781122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350792#discussion_r1829807338
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infrastructure-agent/package.nix b/pkgs/by-name/in/infrastructure-agent/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.buildVersion=${version}"
> +    "-X main.gitCommit=${src.rev}"
> +  ];
> +
> +  CGO_ENABLED = if stdenv.isDarwin then "1" else "0";

Done!
