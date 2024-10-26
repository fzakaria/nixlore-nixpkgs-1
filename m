From: "0xf09f95b4" <0xf09f95b4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add licenses to moby and c-util
Date: Sat, 26 Oct 2024 11:45:17 +0000
Message-ID: <351233.c2439547814@nixpkgs.nixlore.dev>
In-Reply-To: <351233@nixpkgs.nixlore.dev>
References: <351233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351233#issuecomment-2439547814
X-GitHub-Login: 0xf09f95b4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't try to create a complete `meta` copy because the involved packages do have their own descriptions etc. -- but I'll take another stab at de-duplication.

> Note that you can’t really presently rely on every derivation involved in a build having the correct SBOM info because e.g. our fetchers produce derivations that we don’t separately tag with licenses. That should arguably change, but you should be aware of that pervasive fact.

Thanks for the insight!
