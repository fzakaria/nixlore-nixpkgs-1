From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qwerty-fr can't be used as kb_layout in hyprland
Date: Fri, 14 Feb 2025 09:30:14 +0000
Message-ID: <372753.c2658731071@nixpkgs.nixlore.dev>
In-Reply-To: <372753@nixpkgs.nixlore.dev>
References: <372753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372753#issuecomment-2658731071
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@potb Do you think it could be possible to add this trick to the package by modifying /usr/share/X11/xkb/ instead of the user ?

Edit: Here is a draft: https://github.com/NixOS/nixpkgs/pull/381998
