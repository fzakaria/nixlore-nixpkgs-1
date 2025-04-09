From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-http-server: 0.6.10 -> 0.6.12
Date: Wed, 09 Apr 2025 18:40:03 +0000
Message-ID: <395694.c2790619319@nixpkgs.nixlore.dev>
In-Reply-To: <395694@nixpkgs.nixlore.dev>
References: <395694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395694#issuecomment-2790619319
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should be backported as 0.6.12 fixes a security issue

https://github.com/TheWaWaR/simple-http-server/commit/7aa2112249337f865267e2e8657b0c919bd8ecbe#diff-42cb6807ad74b3e201c5a7ca98b911c5fa08380e942be6e4ac5807f8377f87fcL591

versions prior to 0.6.12, when run with `-u` or `--upload`, are vulnerable to path traversal when clients upload files.
