From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sat, 22 Jun 2024 17:36:33 +0000
Message-ID: <262594.c2184123920@nixpkgs.nixlore.dev>
In-Reply-To: <262594@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#issuecomment-2184123920
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `--enable-intelasm` and/or `--enable-aesni` flags cause test failures for me on a modern but (excessively) low-end Intel machine. It seems the runtime detection is not perfect. I'm still doing some debugging and plan to raise the issue upstream but would it be possible to turn them off or are they really critical?
