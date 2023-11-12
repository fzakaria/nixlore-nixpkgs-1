From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add withSmallJaDic flag
Date: Sun, 12 Nov 2023 12:23:53 +0000
Message-ID: <267017.c1807111387@nixpkgs.nixlore.dev>
In-Reply-To: <267017@nixpkgs.nixlore.dev>
References: <267017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267017#issuecomment-1807111387
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How large is the dictionary?

The compression saves around 5 or 6 mb compared to Emacs's default—tiny, I know! The dictionary itself is only used for the Japanese input method, though. If you're not using that (and I'm not) then wasting space with a larger dictionary seems philosophically suboptimal (and one can't easily keep Emacs from using the dictionary entirely).

> If it's not too big maybe we should just enable it by default on 29+?

No strong opinions from my side; I used a default of `false` because that's what Emacs does.
