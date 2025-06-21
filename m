From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-parallel: remove linux platform restriction, add update script, add version check hook
Date: Sat, 21 Jun 2025 00:01:08 +0000
Message-ID: <417839.r2947427680@nixpkgs.nixlore.dev>
In-Reply-To: <417839@nixpkgs.nixlore.dev>
References: <417839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417839#pullrequestreview-2947427680
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise LGTM, seems to build on all platforms. Generally I would prefer splitting independent changes like these into different commits to make it easier to review them separately, however since this is still a pretty small commit that's also fine for me.
