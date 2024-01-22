From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] remove: rtthost
Date: Mon, 22 Jan 2024 09:14:08 +0000
Message-ID: <282831.c1903556143@nixpkgs.nixlore.dev>
In-Reply-To: <282831@nixpkgs.nixlore.dev>
References: <282831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282831#issuecomment-1903556143
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be merged safely because https://github.com/NixOS/nixpkgs/pull/280475 backported `probe-rs` which now includes `rtthost`.
