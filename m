From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: move shellcheck validation to passthru.tests.shellcheck
Date: Fri, 10 Jan 2025 22:27:42 +0000
Message-ID: <372722.c2584547585@nixpkgs.nixlore.dev>
In-Reply-To: <372722@nixpkgs.nixlore.dev>
References: <372722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372722#issuecomment-2584547585
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu it would be useful if we would not need ghc as a build dependency in general to build nixos-option.
Could you just move the check to `passthru.tests` instead? Than we also don't need the complex testing logic.
