From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Sat, 21 Jun 2025 15:49:34 +0000
Message-ID: <409797.rc2160069890@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2157223441@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2157223441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2160069890
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -623,6 +628,50 @@ let
> [...]
> +            edition = "";
> +            sw_edition = "";
> +            target_sw = "";
> +            target_hw = "";
> +            language = "";
> +            other = "";
> +          } // attrs.meta.identifiers.cpeParts or { };
> +          cpe =

Thats a good examples, take a list and search (e.g. once per day): https://nvdlib.com/en/latest/v2/CVEv2.html#searching-cves
