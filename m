From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envoy: 1.32.3 -> 1.33.0
Date: Wed, 15 Jan 2025 15:53:32 +0000
Message-ID: <374003.c2593302268@nixpkgs.nixlore.dev>
In-Reply-To: <374003@nixpkgs.nixlore.dev>
References: <374003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374003#issuecomment-2593302268
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can keep your hash for now. After staging-next is merged, you could try to fetch the FOD again and see whether the hash is different. If it is, it would be good to fix the fetcher to remove the differing files.
