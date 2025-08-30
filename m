From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gupnp_1_6: 1.6.8 -> 1.6.9
Date: Sat, 30 Aug 2025 19:44:38 +0000
Message-ID: <422806.c3239504988@nixpkgs.nixlore.dev>
In-Reply-To: <422806@nixpkgs.nixlore.dev>
References: <422806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422806#issuecomment-3239504988
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builds are sandboxed, so it can only collide with itself.  Therefore they most likely have two or more tests that attempted the same port.
