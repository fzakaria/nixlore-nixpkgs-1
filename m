From: "wilsonehusin" <wilsonehusin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oauth2_proxy: nginx extension module no longer forwards `X-User`
Date: Mon, 29 Apr 2024 00:40:46 +0000
Message-ID: <305266.c2081725310@nixpkgs.nixlore.dev>
In-Reply-To: <305266@nixpkgs.nixlore.dev>
References: <305266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305266#issuecomment-2081725310
X-GitHub-Login: wilsonehusin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wilsonehusin are you able to play around a bit and confirm if the changes mentioned introduced this regression?

@aanderse yes. I can't really pin-point to _what_ exactly since there were a lot of changes. Instead, I just have a local fork from 2e751c0772b9d48ff6923569adfa661b030ab6a2 (prior to the changes mentioned in the PRs above).
