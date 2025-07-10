From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.1.3
Date: Thu, 10 Jul 2025 02:14:58 +0000
Message-ID: <337548.c3055030547@nixpkgs.nixlore.dev>
In-Reply-To: <337548@nixpkgs.nixlore.dev>
References: <337548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337548#issuecomment-3055030547
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "needs upstream fix" tag is not related to nuget-to-nix but is referring to AssetRipper/AssetRipper#1414 (which necessitates the patch in this PR), but yeah, the tag should be removed because that issue is also resolved.

This PR still needs some work: it need to remove the now-unnecessary patch file, and update to the current latest upstream version (and thus .NET 9).
