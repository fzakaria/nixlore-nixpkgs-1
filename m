From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.llama-index: fails to build on master
Date: Thu, 15 May 2025 18:24:50 +0000
Message-ID: <405231.c2884711837@nixpkgs.nixlore.dev>
In-Reply-To: <405231@nixpkgs.nixlore.dev>
References: <405231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405231#issuecomment-2884711837
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was not fixed since the dependency was not added to `llama-parse`, the dependency of `llama-index` that failed.

I fix it in https://github.com/NixOS/nixpkgs/pull/407418
