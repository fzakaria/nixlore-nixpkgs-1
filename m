From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 07:30:31 +0000
Message-ID: <318727.rc1665262056@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.90e07d3e559b@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.90e07d3e559b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665262056
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seahub/default.nix b/pkgs/applications/networking/seahub/default.nix
> @@ -4,34 +4,29 @@
>  , python3
>  , makeWrapper
>  , nixosTests
> +, seafile-server-override ? null

```suggestion
, seafile-server ? python3.pkgs.seaserv
```
this makes a bit more sense imo
