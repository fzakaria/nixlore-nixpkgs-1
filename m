From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ephemeral: drop due to upstream archival
Date: Sat, 12 Apr 2025 12:39:49 +0000
Message-ID: <398111.rc2040648980@nixpkgs.nixlore.dev>
In-Reply-To: <398111.patch.6fdfd229448b@nixpkgs.nixlore.dev>
References: <398111@nixpkgs.nixlore.dev> <398111.patch.6fdfd229448b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398111#discussion_r2040648980
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -564,6 +564,7 @@ mapAliases {
>    EmptyEpsilon = empty-epsilon; # Added 2024-07-14
>    enyo-doom = enyo-launcher; # Added 2022-09-09
>    epdfview = throw "'epdfview' has been removed due to lack of maintenance upstream. Consider using 'qpdfview' instead"; # Added 2024-10-19
> +  ephemeral = throw "'ephemeral' has been archived upstream 2022-04-02"; # added 2025-04-12

nit

```suggestion
  ephemeral = throw "'ephemeral' has been archived by upstream since 2022-04-02"; # added 2025-04-12
```
