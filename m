From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.netbox-contract: 2.3.2 -> 2.4.0"
Date: Mon, 02 Jun 2025 13:48:17 +0000
Message-ID: <413232.c2930828798@nixpkgs.nixlore.dev>
In-Reply-To: <413232@nixpkgs.nixlore.dev>
References: <413232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413232#issuecomment-2930828798
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be transparent: It's just an assumption. Netbox has some breaking changes in 4.3. The plugin system was changed in 4.2, so I interpret this like: Netbox 4.3 is required. I may be able to test this later...
