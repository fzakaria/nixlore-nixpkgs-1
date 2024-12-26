From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distribution: 3.0.0-rc.1 -> 3.0.0-rc.2
Date: Thu, 26 Dec 2024 13:53:18 +0000
Message-ID: <366219.r2523220355@nixpkgs.nixlore.dev>
In-Reply-To: <366219@nixpkgs.nixlore.dev>
References: <366219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366219#pullrequestreview-2523220355
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `__darwinAllowLocalNetworking = true;` after `checkFlags`. This will maybe fix the darwin failure.
