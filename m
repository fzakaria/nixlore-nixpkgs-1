From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-dap-view: init at 2025-01-19
Date: Tue, 21 Jan 2025 21:48:25 +0000
Message-ID: <375427.c2605808339@nixpkgs.nixlore.dev>
In-Reply-To: <375427@nixpkgs.nixlore.dev>
References: <375427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375427#issuecomment-2605808339
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> question: since the plugin requres nvim nightly / 0.11, should we wait until nvim 0.11 is released and in nixpkgs?

Yeah, I think I'm gonna mark it as draft, for now. I was testing it locally and noticed it didn't seem to work how I would have expected. Must be because of the missing nvim api changes.
