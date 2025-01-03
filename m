From: "sents" <sents@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ansible-compat
Date: Fri, 03 Jan 2025 07:21:25 +0000
Message-ID: <370517.c2568787610@nixpkgs.nixlore.dev>
In-Reply-To: <370517@nixpkgs.nixlore.dev>
References: <370517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370517#issuecomment-2568787610
X-GitHub-Login: sents
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test `test_config.py` fails because  test in 24.9.1 is incompatible with current ansible releases as it requests the deprecated `DEFAULT_GATHER_TIMEOUT` option.
We should update ansible-compat to 24.10.0.

Edit: I should put on my glasses when looking for existing pull-requests
