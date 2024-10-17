From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 8.0.3 -> 9.0.0
Date: Thu, 17 Oct 2024 13:31:48 +0000
Message-ID: <346873.r2375259269@nixpkgs.nixlore.dev>
In-Reply-To: <346873@nixpkgs.nixlore.dev>
References: <346873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346873#pullrequestreview-2375259269
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes upstream made to the `Makefile` do not apply to us or rather don't require actions from us.

And the new journald logging is detected automatically, so no need to change our module defaults.

LGTM, thanks.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
