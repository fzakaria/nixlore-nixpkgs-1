From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.equinox: skip failing test on darwin
Date: Thu, 09 Jan 2025 16:24:06 +0000
Message-ID: <372132.c2580724858@nixpkgs.nixlore.dev>
In-Reply-To: <372132@nixpkgs.nixlore.dev>
References: <372132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372132#issuecomment-2580724858
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reference google can find is: https://github.com/jax-ml/jax/issues/21783, maybe updating the darwin sdk we build nanobind against could help?
