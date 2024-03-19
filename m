From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Tue, 19 Mar 2024 15:23:23 +0000
Message-ID: <294347.rc1530605939@nixpkgs.nixlore.dev>
In-Reply-To: <294347.rc1526919965@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.rc1526919965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1530605939
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -45,6 +45,10 @@ Release branch. Used to specify that a package is not going to receive updates t
>  
>  The package’s homepage. Example: `https://www.gnu.org/software/hello/manual/`
>  
> +### `repository` {#var-meta-repository}
> +
> +HTTP-browsable source tree of the package. Automatically set if the package uses a `fetchFrom*` fetcher for its `src`. Example: `https://github.com/forthy42/gforth`

because this field is meant to be presented via a web browser.

would you accept a gemini or gopher link as a value for `meta.homepage`?
