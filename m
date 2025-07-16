From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright-driver.browsers
Date: Wed, 16 Jul 2025 06:16:43 +0000
Message-ID: <425505.c3077027841@nixpkgs.nixlore.dev>
In-Reply-To: <425505@nixpkgs.nixlore.dev>
References: <425505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425505#issuecomment-3077027841
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalekseev I think the issue comes from the `libjxl'` override introduced in https://github.com/NixOS/nixpkgs/commit/a09e851dc4f6327d847c8a6a2f34e82317b534d6 Do you know why we need this override and why we can't use the original libjxl definition?
