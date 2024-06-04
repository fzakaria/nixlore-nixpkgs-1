From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: 17.0.6 -> 18.1.5 on other platforms
Date: Tue, 04 Jun 2024 20:20:09 +0000
Message-ID: <312617.c2148351162@nixpkgs.nixlore.dev>
In-Reply-To: <312617@nixpkgs.nixlore.dev>
References: <312617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312617#issuecomment-2148351162
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fix was made in https://github.com/NixOS/nixpkgs/commit/d0b08ab5de26f0764c5ebbb4d05a1d642ba96f01.  I'm not aware of any other build regressions.  Would any pkgsLLVM users like to check their use cases still work with the update to 18, either with this PR or #312981?
