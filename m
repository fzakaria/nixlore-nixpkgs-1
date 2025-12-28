From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Sun, 28 Dec 2025 13:56:15 +0000
Message-ID: <354755.c3694765638@nixpkgs.nixlore.dev>
In-Reply-To: <354755@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#issuecomment-3694765638
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar thanks for taking a look!

>In the 1st commit, I'd also remove the usage of ${finalAttrs.unwrapped} and the unwrapped argument to mkDerivation, in favor of simply ${clang-unwrapped}

In that case what should exactly remain in that commit? 🤔 (i.e. what would use those `finalAttrs`)
