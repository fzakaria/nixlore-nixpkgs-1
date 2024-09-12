From: "caarlos0" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Thu, 12 Sep 2024 02:14:54 +0000
Message-ID: <339921.c2345119662@nixpkgs.nixlore.dev>
In-Reply-To: <339921@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#issuecomment-2345119662
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, dunno how it worked before, but apparently you also need to `require('avante_lib').load()`

added that to my config, now it works...
