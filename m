From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: only include used optional dependencies in check
Date: Wed, 01 Jan 2025 08:09:15 +0000
Message-ID: <369859.c2566900758@nixpkgs.nixlore.dev>
In-Reply-To: <369859@nixpkgs.nixlore.dev>
References: <369859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369859#issuecomment-2566900758
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I agree that we should override pyopenssl to a previous version.

Correct me if I'm wrong, but I think this will only require a rebuild for those who override extras in the wrapper, as the default wrapper will be cached by hydra? 

Will keep this open for a bit to see if anyone has other thoughts.
