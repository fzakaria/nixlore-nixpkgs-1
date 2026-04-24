From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] contracts: init
Date: Fri, 24 Apr 2026 20:52:23 +0000
Message-ID: <506343.rc3140232003@nixpkgs.nixlore.dev>
In-Reply-To: <506343.patch.64e730792d7d@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev> <506343.patch.64e730792d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343#discussion_r3140232003
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260424205223.vwhf7SZtAGkW3RF4fvRULKweByqmg3STYCXNgfUZgZ0@z>

> diff --git a/nixos/tests/contracts/chaining.nix b/nixos/tests/contracts/chaining.nix
> @@ -0,0 +1,141 @@
> +# Tests contract chaining: a provider that is also a consumer.
> +#
> +# Chain: webapp <- databaseConnection <- fileSecrets

Maybe the diagram shadows a bit, the information in the next paragraph are very informative, but kinda miss in the diagram. I understand your test setup like this.
```
webapp <-[databaseConnection]-- pgProvider <--[fileSecret]-- hardcoded-secret
```
