From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cde: drop
Date: Sat, 17 May 2025 14:48:55 +0000
Message-ID: <407998.rc2094141416@nixpkgs.nixlore.dev>
In-Reply-To: <407998.patch.8bc90bcf8790@nixpkgs.nixlore.dev>
References: <407998@nixpkgs.nixlore.dev> <407998.patch.8bc90bcf8790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407998#discussion_r2094141416
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -401,6 +401,7 @@ mapAliases {
>    cassandra_3_0 = throw "'cassandra_3_0' has been removed has it reached end-of-life"; # Added 2025-03-23
>    cassandra_3_11 = throw "'cassandra_3_11' has been removed has it reached end-of-life"; # Added 2025-03-23
>    cawbird = throw "cawbird has been abandoned upstream and is broken anyways due to Twitter closing its API";
> +  cde = throw "'cde' has been removed as it is unmaintained and broken"; # Added 2025-05-17

```suggestion
  cde = throw "'cde' has been removed as it is unmaintained and broken"; # Added 2025-05-17
```
