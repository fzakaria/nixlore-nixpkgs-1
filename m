From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.4.0 -> 3.5.1
Date: Sun, 02 Feb 2025 19:22:18 +0000
Message-ID: <375449.c2629521966@nixpkgs.nixlore.dev>
In-Reply-To: <375449@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449#issuecomment-2629521966
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thra11 we can't even test that because other dependencies of `osmscout-server` are also broken (you could review https://github.com/NixOS/nixpkgs/pull/375451 btw).
