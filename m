From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smile: init at 2.9.0
Date: Mon, 29 Jan 2024 22:50:27 +0000
Message-ID: <284708.rc1470328996@nixpkgs.nixlore.dev>
In-Reply-To: <284708.rc1469158052@nixpkgs.nixlore.dev>
References: <284708@nixpkgs.nixlore.dev> <284708.rc1469158052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284708#discussion_r1470328996
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smile/package.nix b/pkgs/by-name/sm/smile/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An emoji picker for linux, with custom tags support and localization";
> +    homepage = "https://github.com/mijorus/smile";
> +    license = licenses.gpl3Plus;
> +    mainProgram = "smile";
> +    maintainers = with maintainers; [ ];

You'd have to make a PR adding yourself to `maintainers/maintainer-list.nix`.
