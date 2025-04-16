From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librdf_raptor: drop
Date: Wed, 16 Apr 2025 06:31:50 +0000
Message-ID: <398752.rc2046179326@nixpkgs.nixlore.dev>
In-Reply-To: <398752.patch.4884316af1d1@nixpkgs.nixlore.dev>
References: <398752@nixpkgs.nixlore.dev> <398752.patch.4884316af1d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398752#discussion_r2046179326
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -944,6 +944,7 @@ mapAliases {
>    libquotient = libsForQt5.libquotient; # Added 2023-11-11
>    librarian-puppet-go = throw "'librarian-puppet-go' has been removed, as it's upstream is unmaintained"; # Added 2024-06-10
>    librdf = throw "'librdf' has been renamed to/replaced by 'lrdf'"; # Converted to throw 2024-10-17
> +  librdf_raptor = throw "librdf_raptor has been remove due to failing to build and being unmaintained"; # Added 2024-04-14

```suggestion
  librdf_raptor = throw "librdf_raptor has been remove due to failing to build and being unmaintained"; # Added 2025-04-14
```

hey
