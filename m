From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{libcomps,libdnf,libmodulemd}: remove overrideAttrs
Date: Mon, 30 Jun 2025 11:58:23 +0000
Message-ID: <421212.rc2174904883@nixpkgs.nixlore.dev>
In-Reply-To: <421212@nixpkgs.nixlore.dev>
References: <421212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421212#discussion_r2174904883
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmodulemd/package.nix b/pkgs/by-name/li/libmodulemd/package.nix
> @@ -15,20 +15,24 @@
>    docbook-xsl-nons,
>    docbook_xml_dtd_412,
>    glib,
> +  withPython ? true,

```suggestion
```
What's the point?
