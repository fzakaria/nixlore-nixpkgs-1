From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GJS programs need to be wrapped specially
Date: Mon, 10 Jun 2024 16:12:49 +0000
Message-ID: <318830.c2158787182@nixpkgs.nixlore.dev>
In-Reply-To: <318830@nixpkgs.nixlore.dev>
References: <318830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318830#issuecomment-2158787182
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to patch `package._findEffectiveEntryPointName`, see for example:

https://github.com/NixOS/nixpkgs/blob/aa05442b89788a13a4620f8c71c27e20d449abe8/pkgs/desktops/gnome/core/gnome-shell/wrap-services.patch#L10-L12
