From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace darwin.apple_sdk_11_0.stdenv with stdenv on darwin
Date: Sat, 04 Jan 2025 02:35:39 +0000
Message-ID: <370661.c2570015020@nixpkgs.nixlore.dev>
In-Reply-To: <370661@nixpkgs.nixlore.dev>
References: <370661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370661#issuecomment-2570015020
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that might be a good idea; I’ll test it. Or we could just remove it entirely under the assumption that most people are getting it from the scope.

(These warnings are actually channel blockers, so this is a pretty huge CI footgun… Sorry for not realizing it when I suggested it.)
