From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.muren-nvim: init at 2023-08-26
Date: Tue, 05 Nov 2024 14:49:33 +0000
Message-ID: <353828.c2457377605@nixpkgs.nixlore.dev>
In-Reply-To: <353828@nixpkgs.nixlore.dev>
References: <353828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353828#issuecomment-2457377605
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arf, it might need a setup after all. IIRC that's what the `config = true,` does in the lazy.vim package manager. We should burn those plugins that refuse to work without a `setup` call. Feel free to merge the devilish package as is.
