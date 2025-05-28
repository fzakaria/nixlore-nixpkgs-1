From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 6.14 -> 6.15
Date: Wed, 28 May 2025 10:10:37 +0000
Message-ID: <411295.r2874423133@nixpkgs.nixlore.dev>
In-Reply-To: <411295@nixpkgs.nixlore.dev>
References: <411295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411295#pullrequestreview-2874423133
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is mostly because strace is in each NixOS closure, so a rebuild of VM tests.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
