From: "why-not-try-calmer" <why-not-try-calmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave installable web sites (Progressive Web App) are garbage collected unbeknowst to the user
Date: Tue, 10 Jun 2025 17:57:37 +0000
Message-ID: <270938.c2960161360@nixpkgs.nixlore.dev>
In-Reply-To: <270938@nixpkgs.nixlore.dev>
References: <270938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270938#issuecomment-2960161360
X-GitHub-Login: why-not-try-calmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [chrome package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/google-chrome/package.nix) has:
> ```bash
>      --set CHROME_WRAPPER  "google-chrome-$dist" \
> ```
> So maybe the `brave` package should do something similar and just use the relative application name as opposed to the absolute path?

Thank you for your PR! Lovely
