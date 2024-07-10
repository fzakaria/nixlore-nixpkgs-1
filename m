From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Wed, 10 Jul 2024 01:03:19 +0000
Message-ID: <325926.rc1671420869@nixpkgs.nixlore.dev>
In-Reply-To: <325926.patch.311277204d03@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev> <325926.patch.311277204d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#discussion_r1671420869
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
> @@ -10,58 +18,50 @@
>  , python3
>  
>  # Extra Arguments
> -, type ? ""
> +, withLdap ? false, openldap
> +, withLibedit ? true, libedit

Can you provide us with a rationale behind the inclusion of `byacc` and `libedit`?
