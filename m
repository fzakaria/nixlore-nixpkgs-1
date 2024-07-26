From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: 5.1.9 -> 5.2
Date: Fri, 26 Jul 2024 18:58:59 +0000
Message-ID: <330120.c2253307270@nixpkgs.nixlore.dev>
In-Reply-To: <330120@nixpkgs.nixlore.dev>
References: <330120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330120#issuecomment-2253307270
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bitwig 5.2 depends on `vulkan-loader` because of the new GPU-accelerated UI. Simply bumping the version won't work. My PR adds that dependency: https://github.com/NixOS/nixpkgs/pull/330072
