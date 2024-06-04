From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add tailwindcss-colorizer-cmp.nvim to vimPlugins
Date: Tue, 04 Jun 2024 16:59:09 +0000
Message-ID: <295901.r2096934250@nixpkgs.nixlore.dev>
In-Reply-To: <295901@nixpkgs.nixlore.dev>
References: <295901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295901#pullrequestreview-2096934250
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I haven't tried this plugin but I packaged [tailwindcss-colors.nvim](https://github.com/themaxmarchuk/tailwindcss-colors.nvim) in https://github.com/NixOS/nixpkgs/pull/277632 a few months ago.

This one seems more popular though and should be okay to add once the commit messages are changed to a single `vimPlugins.tailwindcss-colorizer-cmp-nvim: init at <version>`.
