From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] single-file-cli: remove chromedriver from nativeCheckInputs
Date: Wed, 04 Sep 2024 12:32:19 +0000
Message-ID: <339062.c2328864137@nixpkgs.nixlore.dev>
In-Reply-To: <339062@nixpkgs.nixlore.dev>
References: <339062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339062#issuecomment-2328864137
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sweet, looks good to me! I think I had chromedriver because I was trying to get tests working on aarch64-darwin (unfortunately none of the major browsers build on darwin, though chromedriver does).

Unfortunately sandbox issues with local networking got in the way, so we limited to testing to Linux anyway.

Thanks!
