From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.05 creates a new letsencrypt account and breaks CAA
Date: Mon, 03 Jun 2024 07:53:21 +0000
Message-ID: <316608.c2144513531@nixpkgs.nixlore.dev>
In-Reply-To: <316608@nixpkgs.nixlore.dev>
References: <316608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316608#issuecomment-2144513531
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a solid assumption? With a maintainance window of just one month, there is quite some pressure to update NixOS.

> Also, there might be a chance people who already did the upgrade still have their old accounts available, no?

The issue is having to update the CAA records in the DNS, being able to still use the old account does not really matter.
