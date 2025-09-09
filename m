From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: frigate: How to download openvino model?
Date: Tue, 09 Sep 2025 05:14:11 +0000
Message-ID: <401399.c3268901169@nixpkgs.nixlore.dev>
In-Reply-To: <401399@nixpkgs.nixlore.dev>
References: <401399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401399#issuecomment-3268901169
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, it never materalized because omz_downloader was a PITA to package.

But as I already said, this tool and the whole openvino-dev package is deprecated anyway in favor of other solutions.

> That being said, I did the conversion back in March 2025 and can DM you a download link, e.g. on Matrix, IRC or E-Mail.

Thanks! But the model from Hugging Face was also working, plus I solved it like this now: https://github.com/NixOS/nixpkgs/pull/441384
