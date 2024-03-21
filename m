From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jnv: init at 0.1.2
Date: Thu, 21 Mar 2024 17:01:24 +0000
Message-ID: <297476.c2013026243@nixpkgs.nixlore.dev>
In-Reply-To: <297476@nixpkgs.nixlore.dev>
References: <297476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297476#issuecomment-2013026243
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes look great, I'd love to not commit the Cargo.lock to nixpkgs. The `.git` directory is bloated enough as is!

I think you should be able to apply his patch on your local checkout with `curl -L https://github.com/nealfennimore/nixpkgs/pull/1.patch | git am`. Please squash the commits
