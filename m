From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: Replace unsupported dontCheck with doCheck attribute
Date: Thu, 16 May 2024 17:51:15 +0000
Message-ID: <307838.c2115861004@nixpkgs.nixlore.dev>
In-Reply-To: <307838@nixpkgs.nixlore.dev>
References: <307838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307838#issuecomment-2115861004
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so after I've left my review about removing doCheck altogether I asked on the python matrix chat if that was a good practice. I was told that it would be better to keep doCheck = false with the reason for disabling above it.
Sorry for making this more compicated than it needed to be.
