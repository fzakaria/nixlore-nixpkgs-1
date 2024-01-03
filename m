From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove GTK2 from a typical plasma installation
Date: Wed, 03 Jan 2024 04:31:44 +0000
Message-ID: <270266.c1874836933@nixpkgs.nixlore.dev>
In-Reply-To: <270266@nixpkgs.nixlore.dev>
References: <270266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270266#issuecomment-1874836933
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the gtk2 pinentry flavor was the only one that handled both tty and graphical prompts correctly

Same here. But after running into this, I tried qt again. It seems to work fine now. It behaves just like the gtk2 flavor.
