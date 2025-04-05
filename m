From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.3.1 -> 25.4.0
Date: Sat, 05 Apr 2025 21:09:20 +0000
Message-ID: <396421.r2744986594@nixpkgs.nixlore.dev>
In-Reply-To: <396421@nixpkgs.nixlore.dev>
References: <396421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396421#pullrequestreview-2744986594
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 2-tier node_modules also allow us to avoid downloading architecture- dependent binaries during the generation of offlineCache, allowing us to eliminate per-architecture hash which allow easier upgrade.

Sounds awesome! I remarked a minor nit, otherwise this looks good to me.
