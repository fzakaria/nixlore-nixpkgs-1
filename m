From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 0.8.7-beta; nixos/ersatztv init module
Date: Sun, 28 Jul 2024 20:52:59 +0000
Message-ID: <330706.r2203570546@nixpkgs.nixlore.dev>
In-Reply-To: <330706@nixpkgs.nixlore.dev>
References: <330706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330706#pullrequestreview-2203570546
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! May I ask you to add a NixOS test for it? One that at least sets `.enable = true` and does a `curl` request to test the service is listening on the expected port.
