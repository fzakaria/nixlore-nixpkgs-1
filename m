From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jupyterlab: 4.0.10 -> 4.0.11
Date: Tue, 30 Jan 2024 23:12:55 +0000
Message-ID: <283764.c1918071084@nixpkgs.nixlore.dev>
In-Reply-To: <283764@nixpkgs.nixlore.dev>
References: <283764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283764#issuecomment-1918071084
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you want to do about backports here? Normally I'd consider backporting all the bumps from 4.0.6 -> 4.0.11 but i note discussion on #282199 about fragility. So would patching be more appropriate?
