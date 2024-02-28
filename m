From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib`: Remove unneeded polyfills
Date: Wed, 28 Feb 2024 01:08:02 +0000
Message-ID: <287369.r1905104546@nixpkgs.nixlore.dev>
In-Reply-To: <287369@nixpkgs.nixlore.dev>
References: <287369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287369#pullrequestreview-1905104546
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- :heavy_check_mark: All builtins exist in the latest 2.3; 2.3.17.
- :question: How about `2.3` proper?
- :heavy_check_mark: `zip-int-bits.nix` does not have other imports in Nixpkgs, and almost all files are not entrypoints, as usual.
