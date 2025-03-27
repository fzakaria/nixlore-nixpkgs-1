From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add `unpacked` passthru
Date: Thu, 27 Mar 2025 06:16:04 +0000
Message-ID: <392938.c2756859352@nixpkgs.nixlore.dev>
In-Reply-To: <392938@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938#issuecomment-2756859352
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like all the allowAliases stuff isn't necessary? Unless your concern is that it will get picked up by Hydra. Also, can we somehow use `srcOnly` to define this, just to not duplicate the logic?
