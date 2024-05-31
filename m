From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: use mkIfs on the inner attributes
Date: Fri, 31 May 2024 11:05:02 +0000
Message-ID: <315921.c2141786554@nixpkgs.nixlore.dev>
In-Reply-To: <315921@nixpkgs.nixlore.dev>
References: <315921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315921#issuecomment-2141786554
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch that's not good at all, sorry!
I think I'll revert this one now: I don't think it's that pretty to mix `Opt = mkIf` with `(mkIf ... { Opt = ...`, so let's stick to one "style".
