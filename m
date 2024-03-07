From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Thu, 07 Mar 2024 00:54:49 +0000
Message-ID: <284551.c1982142309@nixpkgs.nixlore.dev>
In-Reply-To: <284551@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#issuecomment-1982142309
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we seem to plan to implement multiple sum-types. Does it make sense to categorize them somehow beforehand? Like having them in something like lib.types.sumTypes.attrTag?
Otherwise the changes look good to me and I would build upon them by implementing the next sum-type if this pr is merged.
