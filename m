From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ao3downloader: init at 2025.6.1
Date: Wed, 25 Jun 2025 07:36:42 +0000
Message-ID: <419739.rc2166018392@nixpkgs.nixlore.dev>
In-Reply-To: <419739.patch.a4133153f18a@nixpkgs.nixlore.dev>
References: <419739@nixpkgs.nixlore.dev> <419739.patch.a4133153f18a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419739#discussion_r2166018392
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfquery/default.nix b/pkgs/development/python-modules/pdfquery/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pdfquery"
> +  ];
> +
> +  meta = {
> +    description = "Concise, friendly PDF scraping using JQuery or XPath syntax.";

```suggestion
    description = "Concise, friendly PDF scraping using JQuery or XPath syntax";
```
