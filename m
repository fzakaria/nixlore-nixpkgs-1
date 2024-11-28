From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-sync-client: init at 1.8.0
Date: Thu, 28 Nov 2024 17:42:13 +0000
Message-ID: <359637.rc1862543064@nixpkgs.nixlore.dev>
In-Reply-To: <359637.patch.1fdd6dfe48f7@nixpkgs.nixlore.dev>
References: <359637@nixpkgs.nixlore.dev> <359637.patch.1fdd6dfe48f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359637#discussion_r1862543064
X-GitHub-Login: getchoo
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

```suggestion
  meta = {
    description = "Commandline-utility to list/view/edit/delete entries in a firefox-sync account.";
    homepage = "https://github.com/Mikescher/firefox-sync-client";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ ambroisie ];
    mainProgram = "ffsclient";
  };
```
