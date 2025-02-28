From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] megasync: 5.6.1.0 -> 5.7.1.0
Date: Fri, 28 Feb 2025 21:31:46 +0000
Message-ID: <377302.rc1976031109@nixpkgs.nixlore.dev>
In-Reply-To: <377302@nixpkgs.nixlore.dev>
References: <377302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377302#discussion_r1976031109
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8924,6 +8924,14 @@
> [...]
> +  hackerncoder = {
> +    name = "HackerNCoder";
> +    email = "hackerncoder@encryptionin.space";
> +    matrix = "@hackerncoder:encryptionin.space";
> +    github = "hackerncoder";
> +    githubId = 14183017;
> +    keys = [ { fingerprint = "CFCE 26DD 847F 202D 0A06  508E 7A97 1A86 44ED A48C"; } ];
> +  };

Please add this change alone in a first commit `maintainers: add hackerncoder`.

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions.

Then follow up with the addition as maintainer to `megasync`.
