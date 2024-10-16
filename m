From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] julia_111{,-bin}: init at 1.11.0
Date: Wed, 16 Oct 2024 01:44:39 +0000
Message-ID: <347361.c2415556483@nixpkgs.nixlore.dev>
In-Reply-To: <347361@nixpkgs.nixlore.dev>
References: <347361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347361#issuecomment-2415556483
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the necessary tweaks here: https://github.com/codedownio/nixpkgs/tree/julia_111. Please feel free to cherry-pick, or I can make a follow-up PR if you like.

Out of the top 1000 Julia packages, I'm seeing 13 failures with Julia 1.11, a 98.7% success rate.
