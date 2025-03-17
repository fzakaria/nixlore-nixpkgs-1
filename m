From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 17 Mar 2025 23:09:09 +0000
Message-ID: <388463.rc1999822311@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.cdfecf59dfd6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.cdfecf59dfd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r1999822311
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot_exporter/2_3.nix b/pkgs/by-name/do/dovecot_exporter/2_3.nix
> @@ -0,0 +1,7 @@
> +{
> +  callPackage,
> +  dovecot_2_4,
> +}@args:
> +callPackage ./generic.nix args {
> +  dovecot = dovecot_2_4;

Should this be 2_3? 🤔 
```suggestion
  dovecot_2_3,
}@args:
callPackage ./generic.nix args {
  dovecot = dovecot_2_3;
```
