From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic-unwrapped: 2.15.2 -> 2.16.0
Date: Mon, 03 Mar 2025 01:17:47 +0000
Message-ID: <386424.c2693041859@nixpkgs.nixlore.dev>
In-Reply-To: <386424@nixpkgs.nixlore.dev>
References: <386424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386424#issuecomment-2693041859
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Added it to the fhsEnv with a `useNixpkgsUmu` boolean so the user can easily swap to use the [upstream flake](https://github.com/Open-Wine-Components/umu-launcher?tab=readme-ov-file#from-our-flake) without a lot of hassle. Please let me know if it should be done a different way.~

``` nix
(heroic.override { useNixpkgsUmu = false; })
```
