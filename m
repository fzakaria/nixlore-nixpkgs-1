From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acousticbrainz-client: remove
Date: Tue, 04 Jun 2024 09:52:23 +0000
Message-ID: <316918.rc1625710055@nixpkgs.nixlore.dev>
In-Reply-To: <316918.patch.9ed5c8c88b3c@nixpkgs.nixlore.dev>
References: <316918@nixpkgs.nixlore.dev> <316918.patch.9ed5c8c88b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316918#discussion_r1625710055
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -59,6 +59,7 @@ mapAliases ({
>    AusweisApp2 = ausweisapp; # Added 2023-11-08
>    a4term = a4; # Added 2023-10-06
>    acorn = throw "acorn has been removed as the upstream project was archived"; # Added 2024-04-27
> +  acousticbrainz-client = throw "acousticbrainz-client has been removed since the AcousicBrainz project has been shut down"; # Added 2024-04-27

```suggestion
  acousticbrainz-client = throw "acousticbrainz-client has been removed since the AcousticBrainz project has been shut down"; # Added 2024-06-04
```
