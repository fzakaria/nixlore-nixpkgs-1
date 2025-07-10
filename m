From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.80.113 -> 1.80.115
Date: Thu, 10 Jul 2025 01:42:06 +0000
Message-ID: <422895.c3054910696@nixpkgs.nixlore.dev>
In-Reply-To: <422895@nixpkgs.nixlore.dev>
References: <422895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422895#issuecomment-3054910696
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, merge bot can't be used until all checks pass, and the Darwin checks don't actually run. I wish it did.

As far as I am aware, this is no longer the case. The merge bot will happily proceed with the merge even if ofborg builds are still queued.

See https://github.com/NixOS/nixpkgs-merge-bot/pull/128 and <https://github.com/NixOS/nixpkgs-merge-bot/pull/142>.
