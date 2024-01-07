From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode crashes with NIXOS_OZONE_WL=1
Date: Sun, 07 Jan 2024 00:22:02 +0000
Message-ID: <279261.c1879890883@nixpkgs.nixlore.dev>
In-Reply-To: <279261@nixpkgs.nixlore.dev>
References: <279261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279261#issuecomment-1879890883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are numerous upstream issues with vscode and wayland https://github.com/microsoft/vscode/issues?q=is%3Aissue+is%3Aopen+sort%3Aupdated-desc+in%3Atitle+wayland

For example you need to turn off the fancy menubar or just switch to xwayland.
