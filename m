From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Fri, 13 Dec 2024 14:30:39 +0000
Message-ID: <322400.c2541585667@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2541585667
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leoperegrino oh, regarding the restart issue, there is https://github.com/NixOS/nixpkgs/issues/353059. I found a bug in Docker upstream, will report on https://github.com/NixOS/nixpkgs/issues/353059. Didn't open the PR to upstream Docker yet, because I am working on a small reproducer.
