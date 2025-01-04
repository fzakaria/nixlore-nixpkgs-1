From: "clemjvdm" <clemjvdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pygerber: init at 2.4.2, pytest-lsp: init at 0.4.3
Date: Sat, 04 Jan 2025 19:23:31 +0000
Message-ID: <359437.c2571389131@nixpkgs.nixlore.dev>
In-Reply-To: <359437@nixpkgs.nixlore.dev>
References: <359437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359437#issuecomment-2571389131
X-GitHub-Login: clemjvdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst New issue! Yay! I was able to get everything working with `pytest-lsp` (thanks again). But it seems pygerber's tests pull assets from github (which isn't allowed by the nix build phase).

Is there a good way of solving this? I presume maybe we can fetch them in nix and then patch the tests but I don't have time nor am I qualified to do that I think.
