From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoraise: fix darwin
Date: Wed, 13 Nov 2024 02:04:25 +0000
Message-ID: <355568.r2431519624@nixpkgs.nixlore.dev>
In-Reply-To: <355568@nixpkgs.nixlore.dev>
References: <355568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355568#pullrequestreview-2431519624
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. The `dontConfigure` issue is something that should be revisited when the hook is moved out of the SDK to the `darwin` package set.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
