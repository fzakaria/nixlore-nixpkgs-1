From: "afresquet" <afresquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Mon, 06 May 2024 09:00:39 +0000
Message-ID: <308854.rc1590728603@nixpkgs.nixlore.dev>
In-Reply-To: <308854.rc1590452747@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev> <308854.rc1590452747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#discussion_r1590728603
X-GitHub-Login: afresquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creality-print/package.nix b/pkgs/by-name/cr/creality-print/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    homepage = "https://www.creality.com";
> +    changelog = "https://github.com/CrealityOfficial/CrealityPrint/releases/tag/v${releaseNotesVersion}";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ afresquet ];
> +    mainProgram = "creality-print";
> +  };
> +}

Thank you!
