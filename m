From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: add more `passthru` attributes
Date: Fri, 19 Apr 2024 10:17:31 +0000
Message-ID: <305256.rc1572154087@nixpkgs.nixlore.dev>
In-Reply-To: <305256.patch.d223bbccbef7@nixpkgs.nixlore.dev>
References: <305256@nixpkgs.nixlore.dev> <305256.patch.d223bbccbef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305256#discussion_r1572154087
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
> @@ -291,3 +291,10 @@ in {
>    };
>  })
>  ```
> +You can access the `php` and `vendor` attributes from a package constructed

It is not clear what those attributes are supposed to be.
