From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: 23.2.0 -> 23.5.0
Date: Thu, 21 Nov 2024 03:50:38 +0000
Message-ID: <357699.c2490011027@nixpkgs.nixlore.dev>
In-Reply-To: <357699@nixpkgs.nixlore.dev>
References: <357699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357699#issuecomment-2490011027
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we point this at `staging` instead? Due to https://github.com/NixOS/nixpkgs/commit/982e3fc31d8f83e1f6792e5cfe0af21881a2c801 it keeps causing conflicts that need to be resolved manually. (The backport can still be to the release branch.)
