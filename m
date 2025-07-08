From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: add firefoxRuntime parameter
Date: Tue, 08 Jul 2025 02:47:14 +0000
Message-ID: <423036.rc2191366630@nixpkgs.nixlore.dev>
In-Reply-To: <423036.patch.58b2008d2f59@nixpkgs.nixlore.dev>
References: <423036@nixpkgs.nixlore.dev> <423036.patch.58b2008d2f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423036#discussion_r2191366630
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
> @@ -1,5 +1,6 @@
>  {
>    extraLibs ? [ ],
> +  runtime ? firefox-unwrapped,

```suggestion
  firefoxRuntime ? firefox-unwrapped,
```

Some `runtime` package might pop up in some user config
