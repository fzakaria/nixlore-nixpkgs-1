From: "evalexpr" <evalexpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prr: init at 0.11.0
Date: Mon, 11 Dec 2023 15:30:18 +0000
Message-ID: <273573.rc1422654775@nixpkgs.nixlore.dev>
In-Reply-To: <273573.patch.f1c70b448cf4@nixpkgs.nixlore.dev>
References: <273573@nixpkgs.nixlore.dev> <273573.patch.f1c70b448cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273573#discussion_r1422654775
X-GitHub-Login: evalexpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prr/package.nix b/pkgs/by-name/pr/prr/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = with lib; {
> +    description = "A tool that brings mailing list style code reviews to Github PRs. This means offline reviews and inline comments.";
> +    homepage = "https://github.com/danobi/prr";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ evalexpr ];
> +  };
> +}
> +

Test: this comment was added using `prr`.
