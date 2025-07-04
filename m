From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailwindcss-language-server: Causes local nodejs build
Date: Fri, 04 Jul 2025 07:45:44 +0000
Message-ID: <421556.c3034861954@nixpkgs.nixlore.dev>
In-Reply-To: <421556@nixpkgs.nixlore.dev>
References: <421556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421556#issuecomment-3034861954
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR to use nodejs LTS versions, but kept pnpm_9 as-is since the docs recommend [using versioned attributes.](https://github.com/NixOS/nixpkgs/blob/2e05572a75b5e87bec243346dae8faa9b5025093/doc/languages-frameworks/javascript.section.md?plain=1#L451)
