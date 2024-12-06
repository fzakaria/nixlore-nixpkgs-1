From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_bin: version 1.11 pkg mode not working
Date: Fri, 06 Dec 2024 13:54:52 +0000
Message-ID: <350590.c2523305275@nixpkgs.nixlore.dev>
In-Reply-To: <350590@nixpkgs.nixlore.dev>
References: <350590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350590#issuecomment-2523305275
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you please try https://github.com/NixOS/nixpkgs/pull/362412, it's for fixing the cache invalidation bug, but might be related.
