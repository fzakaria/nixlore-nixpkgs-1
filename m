From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "libfaketime: 0.9.10 -> 0.9.11"
Date: Fri, 06 Jun 2025 07:02:10 +0000
Message-ID: <414065.c2948298309@nixpkgs.nixlore.dev>
In-Reply-To: <414065@nixpkgs.nixlore.dev>
References: <414065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414065#issuecomment-2948298309
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for keeping the newer faketime on *-linux, as it should fix [usage with python's sleep](https://github.com/wolfcw/libfaketime/issues/426)
