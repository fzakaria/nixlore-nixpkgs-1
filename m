From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: 1.7.1 -> 1.8.0, modernize
Date: Sun, 01 Jun 2025 09:53:53 +0000
Message-ID: <412888.c2926920999@nixpkgs.nixlore.dev>
In-Reply-To: <412888@nixpkgs.nixlore.dev>
References: <412888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412888#issuecomment-2926920999
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running the test with jq 1.8.0 outside the nix build environment *does* work. So i suspect some environment variable is expected to be set but is not actually set.
