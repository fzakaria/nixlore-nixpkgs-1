From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alpaca: Not using system GTK theme on NixOS
Date: Tue, 30 Jul 2024 14:16:46 +0000
Message-ID: <331087.c2258467884@nixpkgs.nixlore.dev>
In-Reply-To: <331087@nixpkgs.nixlore.dev>
References: <331087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331087#issuecomment-2258467884
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me, with `catppuccin-gtk`. Maybe there's something to do with your theme? (Is that some simple libadwaita stylesheets?)

Also try setting `ADW_DISABLE_PORTAL=1`.
