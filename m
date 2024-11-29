From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atop (cross)
Date: Fri, 29 Nov 2024 19:31:21 +0000
Message-ID: <360024.c2508457477@nixpkgs.nixlore.dev>
In-Reply-To: <360024@nixpkgs.nixlore.dev>
References: <360024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360024#issuecomment-2508457477
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream should use the pkg-config binary specified in the `PKG_CONFIG` environment variable, and fallback to `pkg-config` by default.
