From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] libepoxy: skip test that is broken on `aarch64-darwin` too
Date: Wed, 23 Apr 2025 14:18:50 +0000
Message-ID: <401127.c2824479020@nixpkgs.nixlore.dev>
In-Reply-To: <401127@nixpkgs.nixlore.dev>
References: <401127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401127#issuecomment-2824479020
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to avoid rebuilds on `x86_64-darwin`. Builds successfully on `aarch64-darwin`.
