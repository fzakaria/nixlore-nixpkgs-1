From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: init at 0.25.0
Date: Fri, 17 Jan 2025 21:33:52 +0000
Message-ID: <353879.c2599252939@nixpkgs.nixlore.dev>
In-Reply-To: <353879@nixpkgs.nixlore.dev>
References: <353879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353879#issuecomment-2599252939
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed https://github.com/tim-janik/jj-fzf/pull/3#issuecomment-2477265702.

Would it be better to use `pkgs.writeShellApplication` or maybe `wrapProgram`?

resholve seems a bit complex.

~~Also, we might need to pin the jujutsu version to match upstream's.~~ EDIT: not really, we just need the minimum jj version.

cc @emilazy @YPares
