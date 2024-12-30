From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passage is unable to copy to clipboard on macOS
Date: Mon, 30 Dec 2024 16:43:46 +0000
Message-ID: <369314.c2565702410@nixpkgs.nixlore.dev>
In-Reply-To: <369314@nixpkgs.nixlore.dev>
References: <369314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369314#issuecomment-2565702410
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the trick is to apply `../../../tools/security/pass/set-correct-program-name-for-sleep.patch` in `passage`.
At least I cannot reproduce the issue anymore on a mac with that patch applied.
Will report this upstream and prepare a patch later.
