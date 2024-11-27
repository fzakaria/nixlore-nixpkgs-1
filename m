From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Wed, 27 Nov 2024 01:21:53 +0000
Message-ID: <352277.c2502411523@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2502411523
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, realized nativeCheckInputs didn't get passed in to the nvimRequireCheck so I added them to the rtp for the nvim command to test the plugin. Moved the `nvim-web-devicons` and `nvim-cmp` dependencies to be just nativeCheckInputs so we can still verify plugins but not bundle those dependencies for people who might want to supply alternative plugins.
