From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: 0.72.3 -> 0.73.1
Date: Mon, 20 May 2024 08:13:42 +0000
Message-ID: <312481.c2119915201@nixpkgs.nixlore.dev>
In-Reply-To: <312481@nixpkgs.nixlore.dev>
References: <312481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312481#issuecomment-2119915201
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a cursory test of this diff against a slightly later nixpkgs on aarch64-darwin, and the resulting `fsautocomplete` seemed to work fine as the LSP for neovim, both with and without the new `--use-fcs-transparent-compiler`.
