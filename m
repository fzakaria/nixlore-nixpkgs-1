From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: configurable package and extraPackages
Date: Tue, 26 Dec 2023 11:39:48 +0000
Message-ID: <276525.c1869480169@nixpkgs.nixlore.dev>
In-Reply-To: <276525@nixpkgs.nixlore.dev>
References: <276525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276525#issuecomment-1869480169
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't really considered it.

On the one hand, making the service restart automatically introduces the potential for unexpected data loss: any unsaved notebooks will be lost and all computation results will be lost.

On the other hand, nobody can really claim a system upgrade caught them by surprise, so maybe the above is fine.

I'm fine with making the service `restartIfChanged`, but I don't have a strong opinion on the matter.
