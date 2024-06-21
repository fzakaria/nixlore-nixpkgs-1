From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install just Symbols Only Nerd Font
Date: Fri, 21 Jun 2024 07:54:53 +0000
Message-ID: <321263.c2182209017@nixpkgs.nixlore.dev>
In-Reply-To: <321263@nixpkgs.nixlore.dev>
References: <321263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321263#issuecomment-2182209017
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar no, that command runs just fine. it runs out of memory trying to build all nerd fonts (i.e. just the nerdfonts package, no override).
