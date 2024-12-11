From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.encodec: replace torch*-bin with torch*
Date: Wed, 11 Dec 2024 19:48:37 +0000
Message-ID: <364079.c2536971548@nixpkgs.nixlore.dev>
In-Reply-To: <364079@nixpkgs.nixlore.dev>
References: <364079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364079#issuecomment-2536971548
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to imply torchaudio is broken (unrelated to this PR) where cudaCapabilities are (likely) null.
