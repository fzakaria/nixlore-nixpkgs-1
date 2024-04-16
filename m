From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] liberfa: 2.0.0 -> 2.0.1
Date: Tue, 16 Apr 2024 07:22:36 +0000
Message-ID: <304351.c2058408168@nixpkgs.nixlore.dev>
In-Reply-To: <304351@nixpkgs.nixlore.dev>
References: <304351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304351#issuecomment-2058408168
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks astropy because it needs a [patch](https://github.com/astropy/astropy/commit/3727e36ec2473c6a602d57c29cb075e62863c64c). I close this PR.
