From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirv-llvm-translator: cherry-pick a patch to fix build with latest spirv-headers
Date: Sun, 28 Jan 2024 18:03:37 +0000
Message-ID: <282006.c1913676682@nixpkgs.nixlore.dev>
In-Reply-To: <282006@nixpkgs.nixlore.dev>
References: <282006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282006#issuecomment-1913676682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is what upstream is using and their code in intel-graphics-compiler is hairy and often enough breaks even in the current branch. I don't think we can lift that to some other major version.
