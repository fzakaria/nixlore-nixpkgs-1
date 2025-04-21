From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Mon, 21 Apr 2025 12:42:10 +0000
Message-ID: <394444.c2818337410@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-2818337410
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it didn’t seem like there was appetite to deal with compatibility breaks in the many projects setting old CMake versions before branch‐off. We’re already seemingly getting one fewer `staging-next` before release than hoped for. This should be able to land [somewhere around the 8th](https://github.com/nixos/nixpkgs/issues/390768) for 25.11.
