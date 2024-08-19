From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: setup-hook.sh: unify indentation
Date: Mon, 19 Aug 2024 15:53:51 +0000
Message-ID: <335679.c2296907128@nixpkgs.nixlore.dev>
In-Reply-To: <335679@nixpkgs.nixlore.dev>
References: <335679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335679#issuecomment-2296907128
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're in here reformatting, I'd merge `shfmt` on this file.

I format it with `shfmt --indent 4` and then manually revert changes unrelated to indentation.

It would be great to keep it `shfmt`. Should we keep the four-space indentation or re-indent it with tabs?
