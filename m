From: "tovrstra" <tovrstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape and fira-go: Broken Inkscape PDF export of documents containing text with the FiraGo font
Date: Thu, 06 Mar 2025 09:16:25 +0000
Message-ID: <387541.c2703256221@nixpkgs.nixlore.dev>
In-Reply-To: <387541@nixpkgs.nixlore.dev>
References: <387541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387541#issuecomment-2703256221
X-GitHub-Login: tovrstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a workaround for Nixos, namely to install the FiraGO TTF version of the font in `~/.local/share/fonts` instead of the OTF version. (OTF works fine on Fedora though.)
