From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Tue, 26 Mar 2024 02:16:13 +0000
Message-ID: <288898.rc1538501271@nixpkgs.nixlore.dev>
In-Reply-To: <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev> <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#discussion_r1538501271
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +, pcre
> +, darwin
> +, ladspaH
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "juce";
> +  version = "7.0.9";

JUCE 7.0.10 is out, so this should probably be updated.
