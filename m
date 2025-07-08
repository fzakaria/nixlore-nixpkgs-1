From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-car: init at 2.16.0
Date: Tue, 08 Jul 2025 15:44:23 +0000
Message-ID: <423507.rc2192870507@nixpkgs.nixlore.dev>
In-Reply-To: <423507.rc2192867235@nixpkgs.nixlore.dev>
References: <423507@nixpkgs.nixlore.dev> <423507.rc2192867235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423507#discussion_r2192870507
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-car/package.nix b/pkgs/by-name/go/go-car/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "A content addressible archive utility";

good catch but this typo is also in the upstream description
