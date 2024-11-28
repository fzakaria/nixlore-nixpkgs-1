From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 28 Nov 2024 16:24:54 +0000
Message-ID: <287852.rc1862461469@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1862461469
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
> @@ -0,0 +1,191 @@
> +# Factor {#sec-language-factor}
> +
> +## Development Environment {#ssec-dev-env}

```suggestion
## Development Environment {#ssec-factor-dev-env}
```

I strongly recommend namespacing those identifiers, because they are (and will forever stay) global and contributors do use them for mnemonics, and they will be quite confused if `dev-env` is not about generic development environments.
