From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_3: add knownVulnerabilities
Date: Mon, 07 Jul 2025 22:58:55 +0000
Message-ID: <420974.rc2191147262@nixpkgs.nixlore.dev>
In-Reply-To: <420974.rc2191130563@nixpkgs.nixlore.dev>
References: <420974@nixpkgs.nixlore.dev> <420974.rc2191130563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420974#discussion_r2191147262
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -159,6 +159,15 @@ lib.makeExtensible (
>              patch-monitorfdhup
>            ];
>            self_attribute_name = "nix_2_3";
> +          knownVulnerabilities = [
> +            "CVE-2024-38531"
> +            "CVE-2024-47174"
> +            "CVE-2025-46415"
> +            "CVE-2025-46416"

That weakness about abstract domain sockets is still present, but not the vulnerability described in the CVE. Known exploit chains are fixed.
