From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktls-utils: init at 0.10
Date: Mon, 18 Dec 2023 19:37:44 +0000
Message-ID: <275099.rc1430573098@nixpkgs.nixlore.dev>
In-Reply-To: <275099.rc1430282619@nixpkgs.nixlore.dev>
References: <275099@nixpkgs.nixlore.dev> <275099.rc1430282619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275099#discussion_r1430573098
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kt/ktls-utils/package.nix b/pkgs/by-name/kt/ktls-utils/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  meta = with lib; {
> +    description = "TLS handshake utilities for in-kernel TLS consumers";
> +    homepage = "https://github.com/oracle/ktls-utils";
> +    changelog = "https://github.com/oracle/ktls-utils/blob/${src.rev}/NEWS";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ ];
> +    mainProgram = "ktls-utils";
> +    platforms = platforms.all;

Sorry, saw some issues about FreeBSD but it does only support linux.
