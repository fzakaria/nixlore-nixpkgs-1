From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu23: drop
Date: Wed, 17 Sep 2025 20:51:13 +0000
Message-ID: <421587.c3304526765@nixpkgs.nixlore.dev>
In-Reply-To: <421587@nixpkgs.nixlore.dev>
References: <421587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421587#issuecomment-3304526765
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be rebased after the following are merged:

* PR #443517
* PR #443523

This will give packages using zulu23 the opportunity to migrate to zulu25 which is LTS.
