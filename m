From: "criyle" <criyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-judge: init at 1.8.0
Date: Sat, 11 Nov 2023 11:45:41 +0000
Message-ID: <266576.rc1390211855@nixpkgs.nixlore.dev>
In-Reply-To: <266576.rc1390199900@nixpkgs.nixlore.dev>
References: <266576@nixpkgs.nixlore.dev> <266576.rc1390199900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266576#discussion_r1390211855
X-GitHub-Login: criyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-judge/package.nix b/pkgs/by-name/go/go-judge/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  CGO_ENABLED = 0;
> +
> +  meta = with lib; {
> +    description = "High performance sandbox service based on container technologies";
> +    homepage = "https://github.com/criyle/go-judge";
> +    license = licenses.mit;

Thanks, updated
