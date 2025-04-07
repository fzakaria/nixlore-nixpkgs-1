From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tbb_{2021_11,2022_0}: Fix build on Windows
Date: Mon, 07 Apr 2025 00:20:30 +0000
Message-ID: <396676.c2781752962@nixpkgs.nixlore.dev>
In-Reply-To: <396676@nixpkgs.nixlore.dev>
References: <396676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396676#issuecomment-2781752962
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/uxlfoundation/oneTBB/pull/1696 this will allow a better fix, but I am in no rush to `fetchpatch` those things before they are merged. Building tests that we don't yet run is just not that important.
