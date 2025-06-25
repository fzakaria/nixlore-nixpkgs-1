From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_ham: fold into standard kernels
Date: Wed, 25 Jun 2025 18:57:22 +0000
Message-ID: <419546.c3005826601@nixpkgs.nixlore.dev>
In-Reply-To: <419546@nixpkgs.nixlore.dev>
References: <419546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419546#issuecomment-3005826601
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does CONFIG_HAMRADIO cause other things to be compiled in as built-ins? We might want to make everything we can a module.
