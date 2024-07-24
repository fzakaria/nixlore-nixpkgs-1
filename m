From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: Use cat config in pre-start repo initialization check
Date: Wed, 24 Jul 2024 15:13:21 +0000
Message-ID: <307962.r2197043380@nixpkgs.nixlore.dev>
In-Reply-To: <307962@nixpkgs.nixlore.dev>
References: <307962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307962#pullrequestreview-2197043380
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Been using `restic cat config` for quite some time now personally in some custom module. Works great and also is faster than `snapshots`.

Thanks :)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
