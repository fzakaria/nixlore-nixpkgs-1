From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: 0.7.1 -> 0.7.2 and fix media uploads
Date: Sun, 27 Oct 2024 08:15:12 +0000
Message-ID: <351247.c2439902760@nixpkgs.nixlore.dev>
In-Reply-To: <351247@nixpkgs.nixlore.dev>
References: <351247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351247#issuecomment-2439902760
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix is not in a release yet, the recommendation from [mautrix/signal#564 (comment)](https://github.com/mautrix/signal/issues/564#issuecomment-2427399352) is to use `main` instead

Do you know which commit in particular fixed it? The usual procedure would then be to only pull in that commit / PR as a patch into nixpkgs until the next release.

Edit: I suppose it's https://github.com/mautrix/signal/commit/b09995a892c9930628e1669532d9c1283a4938c8, will try with that as a patch
Edit 2: Yup that was it, uploads now work again with this PR
