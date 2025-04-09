From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espup: Set passthru.updateScript
Date: Wed, 09 Apr 2025 12:17:11 +0000
Message-ID: <392535.c2789506474@nixpkgs.nixlore.dev>
In-Reply-To: <392535@nixpkgs.nixlore.dev>
References: <392535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392535#issuecomment-2789506474
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this actually broke the automatic update procedure. As you can see, there have already been automatic updates for this https://github.com/NixOS/nixpkgs/pulls?q=espup+author%3Ar-ryantm . This happens because this is a rust package as you can see on the annotation "Updates performed: Rust version update".

Now it is stuck at the v0.15 update which it would have done today:  https://r.ryantm.com/log/espup/2025-04-09.log . I suggest to revert this.
