From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plugins don't work well for nixpkgs or NixOS
Date: Thu, 16 Feb 2023 07:40:40 +0000
Message-ID: <295035.c1988793555@nixpkgs.nixlore.dev>
In-Reply-To: <295035@nixpkgs.nixlore.dev>
References: <295035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295035#issuecomment-1988793555
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of NSS modules, by simply not loading these libraries in memory, but doing requests via nscd (and the more reliable nsncd alternative, https://github.com/NixOS/nixpkgs/pull/196917)
