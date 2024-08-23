From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: fix darwin build
Date: Fri, 23 Aug 2024 14:28:41 +0000
Message-ID: <336786.c2307212511@nixpkgs.nixlore.dev>
In-Reply-To: <336786@nixpkgs.nixlore.dev>
References: <336786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336786#issuecomment-2307212511
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should use `build-system = [ setuptools ];` in this case?
