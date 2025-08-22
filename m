From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flang,flang-rt: init for LLVM 21+
Date: Fri, 22 Aug 2025 21:52:24 +0000
Message-ID: <391942.c3215775827@nixpkgs.nixlore.dev>
In-Reply-To: <391942@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942#issuecomment-3215775827
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, https://github.com/NixOS/nixpkgs/pull/428306 got merged instead of this. We’re going to bump the default LLVM to 21 soon, though, so if it makes the packaging nicer here then it might be best to go with this approach rather than keeping around Flang 20…
