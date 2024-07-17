From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddns-updater: Add module and update script
Date: Wed, 17 Jul 2024 16:10:33 +0000
Message-ID: <304624.c2233688526@nixpkgs.nixlore.dev>
In-Reply-To: <304624@nixpkgs.nixlore.dev>
References: <304624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304624#issuecomment-2233688526
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented the requested changes, and realized that there was no reason to have a default listening address at all and so removed all default envvars.

Thanks for the time you're putting into reviewing this!
