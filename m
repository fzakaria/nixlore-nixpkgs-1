From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: 1.6.1 -> 1.7.0; enable TBB multi-threading support
Date: Wed, 19 Mar 2025 22:11:04 +0000
Message-ID: <390458.c2738287520@nixpkgs.nixlore.dev>
In-Reply-To: <390458@nixpkgs.nixlore.dev>
References: <390458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390458#issuecomment-2738287520
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@silvanshade You can backport the `tbb` version you need to 24.11 as a new package. I think that should unblock you?
