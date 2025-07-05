From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-cxx: init at 2.6.1
Date: Sat, 05 Jul 2025 10:54:57 +0000
Message-ID: <417589.rc2187097323@nixpkgs.nixlore.dev>
In-Reply-To: <417589.patch.89f56d4b736a@nixpkgs.nixlore.dev>
References: <417589@nixpkgs.nixlore.dev> <417589.patch.89f56d4b736a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417589#discussion_r2187097323
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbus-cxx/package.nix b/pkgs/by-name/db/dbus-cxx/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  buildInputs = [ libsigcxx30 ];
> +
> +  meta = {
> +    homepage = "https://github.com/dbus-cxx/dbus-cxx";
> +    description = "DBus-cxx provides an object-oriented interface to DBus";
> +    license = lib.licenses.lgpl3;

```suggestion
    license = withlib.licenses; [
      lgpl3Plus
      # or
      bsd3
    ];
```
