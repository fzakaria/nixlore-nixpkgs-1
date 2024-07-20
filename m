From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytest-cov-stub: init at 1.0.0
Date: Sat, 20 Jul 2024 18:39:45 +0000
Message-ID: <328550.c2241257415@nixpkgs.nixlore.dev>
In-Reply-To: <328550@nixpkgs.nixlore.dev>
References: <328550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328550#issuecomment-2241257415
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Seems like a reasonable enough approach. Is `pytest-cov` really so slow that it’s worth the effort to stub this out? Or is it a matter of avoiding spurious failures?
