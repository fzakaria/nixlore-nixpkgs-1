From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Wed, 05 Jun 2024 10:51:30 +0000
Message-ID: <316934.rc1627503553@nixpkgs.nixlore.dev>
In-Reply-To: <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev> <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#discussion_r1627503553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -19,6 +19,8 @@
>  - `openssh` and `openssh_hpn` are now compiled without Kerberos 5 / GSSAPI support in an effort to reduce the attack surface of the components for the majority of users. Users needing this support can
>    use the new `opensshWithKerberos` and `openssh_hpnWithKerberos` flavors (e.g. `programs.ssh.package = pkgs.openssh_gssapi`).
>  
> +- The `openssh` module now uses upstream's default cryptographic algorithms, as part of a broad effort to reduce the upstream diff in response to the 2024 xz incident.

```suggestion
- The `openssh` module now uses upstream's default cryptographic algorithms in an effort to reduce required maintenance.
```
I think mentioning xz here will just trigger unnecessary questions and lead people into a wrong direction.
