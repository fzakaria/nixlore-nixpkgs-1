From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: fix cross to executable host
Date: Sat, 11 May 2024 17:51:46 +0000
Message-ID: <310814.c2105974265@nixpkgs.nixlore.dev>
In-Reply-To: <310814@nixpkgs.nixlore.dev>
References: <310814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310814#issuecomment-2105974265
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it should be used instead of direct comparison, because of something weird to do with function pointers.
