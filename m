From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errbot: missing setuptools dependency for pkg_resources
Date: Sat, 19 Apr 2025 15:42:35 +0000
Message-ID: <387562.rc2051510871@nixpkgs.nixlore.dev>
In-Reply-To: <387562.patch.21a266b618bd@nixpkgs.nixlore.dev>
References: <387562@nixpkgs.nixlore.dev> <387562.patch.21a266b618bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387562#discussion_r2051510871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/errbot/package.nix b/pkgs/by-name/er/errbot/package.nix
> @@ -38,6 +38,7 @@ python3.pkgs.buildPythonApplication rec {
>      slixmpp
>      python-telegram-bot
>      webtest
> +    setuptools # for pkg_resources

```suggestion
    setuptools
    slixmpp
    python-telegram-bot
    webtest
```

not like it is undocumented https://github.com/errbotio/errbot/blob/653656d8dd96e84c3b7974bf2cbec30806bd6cdf/setup.py#L31
