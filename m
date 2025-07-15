From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-rss-plugin-markasread: init at 2022-07-05
Date: Tue, 15 Jul 2025 20:39:39 +0000
Message-ID: <425189.rc2208623102@nixpkgs.nixlore.dev>
In-Reply-To: <425189.patch.354a649b1d46@nixpkgs.nixlore.dev>
References: <425189@nixpkgs.nixlore.dev> <425189.patch.354a649b1d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425189#discussion_r2208623102
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix b/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tt-rss-plugin-markasread";
> +  version = "0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "Elv1zz";
> +    repo = "ttrss_plugin-markasread";
> +    tag = finalAttrs.version;

```suggestion
    tag = "v${finalAttrs.version}";
```
