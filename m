From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.world-bank-data: init at 0.1.4
Date: Mon, 21 Oct 2024 22:36:45 +0000
Message-ID: <347774.rc1809616369@nixpkgs.nixlore.dev>
In-Reply-To: <347774.patch.9aae1cd7102c@nixpkgs.nixlore.dev>
References: <347774@nixpkgs.nixlore.dev> <347774.patch.9aae1cd7102c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347774#discussion_r1809616369
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9330,6 +9330,20 @@
> [...]
> +    email = "itepastra@gmail.com";
> +    keys = [
> +      {
> +        fingerprint = "E681 4CAF 06AE B076 D55D  3E32 A16C DCBF 1472 541F";
> +      }
> +      {
> +        fingerprint = "F960 8602 323A F7AB 7603  43C9 A9DD F987 11FA B741";
> +      }

can you drop this second fingerprint? The first fingerprint is the one used to sign the two commits in this PR so that's the only one I can readily verify matches.
