From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-sync-client: init at 1.8.0
Date: Thu, 28 Nov 2024 18:22:18 +0000
Message-ID: <359637.rc1862577575@nixpkgs.nixlore.dev>
In-Reply-To: <359637.rc1862543064@nixpkgs.nixlore.dev>
References: <359637@nixpkgs.nixlore.dev> <359637.rc1862543064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359637#discussion_r1862577575
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefox-sync-client/package.nix b/pkgs/by-name/fi/firefox-sync-client/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Commandline-utility to list/view/edit/delete entries in a firefox-sync account.";
> +    homepage = "https://github.com/Mikescher/firefox-sync-client";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ambroisie ];
> +    mainProgram = "ffsclient";
> +  };

Sure, though IMHO `with lib` at `meta` level should be accepted as a "neutral pattern".
