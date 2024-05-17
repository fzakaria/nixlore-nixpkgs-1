From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.2 -> 0.15.3
Date: Fri, 17 May 2024 16:06:24 +0000
Message-ID: <312273.c2117922196@nixpkgs.nixlore.dev>
In-Reply-To: <312273@nixpkgs.nixlore.dev>
References: <312273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312273#issuecomment-2117922196
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can monitor the channels at https://status.nixos.org/

Looks like the current unstable commit there was yesterday, so this will probably make it into the next or next to next cut.

If you need it earlier, you can update the inputs in your nix-channel or flake to point to  [baf54cd](https://github.com/NixOS/nixpkgs/commit/baf54cdc1df81f72081e35e82a17fc01bd605aa2), or any commit after that - even if it hasn't landed on unstable, it will still be usable by almost anything in the nix ecosystem as long as you tell them where to look - the only downside would be some loss of caching, so you might have to build a few more things locally
