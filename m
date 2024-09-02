From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu-vm: disallow nullable diskSize
Date: Mon, 02 Sep 2024 15:30:53 +0000
Message-ID: <338967.c2324991690@nixpkgs.nixlore.dev>
In-Reply-To: <338967@nixpkgs.nixlore.dev>
References: <338967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338967#issuecomment-2324991690
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for merging so quickly. The claimed rebuilds are not a problem? Maybe it's wrong due to the re-targeting? Changing the options type shouldn't really affect the built outputs in my understanding (except for i.e. optionsDocs ofc)

Agreed, I don't see how changing a type should case any rebuild, besides maybe the manual.
