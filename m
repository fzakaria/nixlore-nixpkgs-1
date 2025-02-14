From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add KeePassXC program settings
Date: Fri, 14 Feb 2025 17:28:44 +0000
Message-ID: <262631.c2659894290@nixpkgs.nixlore.dev>
In-Reply-To: <262631@nixpkgs.nixlore.dev>
References: <262631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262631#issuecomment-2659894290
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I started giving this a go, it seems to take, but I get an annoying warning on every start when the config is located in the store, due to https://github.com/keepassxreboot/keepassxc/blob/0b5ae1775cfb34143ee628694daee69e4765bbc7/src/gui/MainWindow.cpp#L621C19-L624

Additionally, the config from the UI doesn't seem to take; when I click OK, it doesn't seem to save the changes in the local config.
