From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsautocomplete: doesn't attach to NixVim (neovim) since upgrade
Date: Thu, 23 Nov 2023 19:27:44 +0000
Message-ID: <269448.c1824844270@nixpkgs.nixlore.dev>
In-Reply-To: <269448@nixpkgs.nixlore.dev>
References: <269448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269448#issuecomment-1824844270
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MikaelFangel I can confirm you findings. It's an issue with 0.68.0. I'll do some more investigation before filing an issue upstream.

for now, you can pin you fsautocomplete to 0.67.0
