From: "starzation" <starzation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hareThirdParty.hare-compress: init at unstable-2023-10-30
Date: Wed, 13 Dec 2023 11:12:33 +0000
Message-ID: <272000.c1853720445@nixpkgs.nixlore.dev>
In-Reply-To: <272000@nixpkgs.nixlore.dev>
References: <272000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272000#issuecomment-1853720445
X-GitHub-Login: starzation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> LGTM, just a question: are these files intentional?
> 
>     * `results/hareThirdParty.hare-compress/src/hare/third-party/compress/flate/+test.ha`
> 
>     * `results/hareThirdParty.hare-compress/src/hare/third-party/compress/zlib/+test.ha`

@pbsds Sorry for late response. They are intentional, by hare maintainer team, in hare compress [Makefile](https://git.sr.ht/~sircmpwn/hare-compress/tree/master/item/Makefile#L34) they copy everything from `flate/` and `zlib` that include test file.
