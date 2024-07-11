From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chirp: 0.4.0-unstable-2024-05-24 -> 0.4.0-unstable-2024-07-05, python311Packages.suds: init at 1.1.2
Date: Thu, 11 Jul 2024 10:08:11 +0000
Message-ID: <326171.rc1673763073@nixpkgs.nixlore.dev>
In-Reply-To: <326171.patch.a445123f0c8c@nixpkgs.nixlore.dev>
References: <326171@nixpkgs.nixlore.dev> <326171.patch.a445123f0c8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326171#discussion_r1673763073
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
> @@ -3,20 +3,20 @@
>  , writeShellScript
>  , glib
>  , gsettings-desktop-schemas
> -, python3
> +, python311Packages

```suggestion
, python3
```

Let's keep it as is to have a stable interface, and set `python = python311;` in all-packages.nix.
