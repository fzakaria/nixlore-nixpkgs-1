From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.6.1 -> 17.6.3, switch to requireFile
Date: Mon, 31 Mar 2025 14:32:30 +0000
Message-ID: <393795.r2729510784@nixpkgs.nixlore.dev>
In-Reply-To: <393795@nixpkgs.nixlore.dev>
References: <393795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393795#pullrequestreview-2729510784
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks!

After what VMWare has done, people may want to stick to an older version, can you make overriding easier? Currently when overriding the `src`, the old `src` will still be used in the `unpackPhase`, can you use the `finalAttrs` pattern to fix this? It would be nice if we could override the version too.
