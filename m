From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix linkOpenSSL=false by linking libxcrypt
Date: Sun, 28 Apr 2024 13:14:33 +0000
Message-ID: <307464.c2081481907@nixpkgs.nixlore.dev>
In-Reply-To: <307464@nixpkgs.nixlore.dev>
References: <307464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307464#issuecomment-2081481907
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeking review from @mweinelt re the introduction of libxcrypt, for when `linkOpenssl = false`. Does this sound reasonable? Prior to this PR, setting `linkOpenssl = false` would fail at link time looking for the `crypt` symbol.
