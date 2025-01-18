From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: 0.18.1 -> 0.21.0
Date: Sat, 18 Jan 2025 18:43:46 +0000
Message-ID: <374710.c2599835561@nixpkgs.nixlore.dev>
In-Reply-To: <374710@nixpkgs.nixlore.dev>
References: <374710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374710#issuecomment-2599835561
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I updated to use "tag" instead of "rev". I'm not 100% sure what you mean by the revdeps - do you mean posting the result of nixpkgs-review? If so, I ran `nixpkgs-review pr 374710 --no-shell --post-result` and it posted the result - it didn't build anything outside of this package, however.
