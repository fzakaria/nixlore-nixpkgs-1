From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [staging-next] Pile of assorted fixes
Date: Tue, 02 Jul 2024 12:35:39 +0000
Message-ID: <323849.c2203050471@nixpkgs.nixlore.dev>
In-Reply-To: <323849@nixpkgs.nixlore.dev>
References: <323849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323849#issuecomment-2203050471
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSSL — same thing, but via fetchpatch. For Python 3.12 it backports GYP changes (i.e. changing distutils to packaging).
https://github.com/NixOS/nixpkgs/pull/262124/commits/50463bbbfde182a6cb95a086daabaef3d2b05b4c
