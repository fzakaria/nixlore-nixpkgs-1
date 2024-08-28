From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vim-language-server on darwin
Date: Wed, 28 Aug 2024 13:25:51 +0000
Message-ID: <337666.c2315315642@nixpkgs.nixlore.dev>
In-Reply-To: <337666@nixpkgs.nixlore.dev>
References: <337666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337666#issuecomment-2315315642
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've `bisect --first-parent`ed it to 9ccfa877218074582ff21fe950944fa0a7240248, which isn't _super_ helpful...
