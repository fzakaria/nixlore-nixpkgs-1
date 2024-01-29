From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk.frameworks.CoreFoundation: drop hook
Date: Mon, 29 Jan 2024 00:44:10 +0000
Message-ID: <284629.c1913787065@nixpkgs.nixlore.dev>
In-Reply-To: <284629@nixpkgs.nixlore.dev>
References: <284629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284629#issuecomment-1913787065
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped the label. I have a flake that builds the Darwin channel blockers plus some other packages that I’ll let run overnight. It going to build ~10k paths (total for both architectures) on top of the ones built already. I’ll report back when it’s done.
