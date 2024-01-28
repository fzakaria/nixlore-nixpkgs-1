From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: fix frontend build on aarch64
Date: Sun, 28 Jan 2024 13:40:40 +0000
Message-ID: <284505.c1913600572@nixpkgs.nixlore.dev>
In-Reply-To: <284505@nixpkgs.nixlore.dev>
References: <284505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284505#issuecomment-1913600572
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So fun thing, it builds on ofborg, but on my Orange Pi it OOMs. Trying now with `export NODE_OPTIONS=--max_old_space_size=4096`, supposedly it should help?
