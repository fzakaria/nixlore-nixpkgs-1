From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Mon, 23 Jun 2025 12:56:24 +0000
Message-ID: <418473.c2996393866@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-2996393866
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange to me, since both [25.05](https://github.com/NixOS/nixpkgs/blob/b2485d56967598da068b5a6946dadda8bfcbcd37/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix) and [unstable](https://github.com/NixOS/nixpkgs/blob/4206c4cb56751df534751b058295ea61357bbbaa/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix) seem to package the exact same source tarball...

Then this might happen if some regression in video drivers has happened since 25.05...

Also this seems like this isn't a floorp issue anymore, but a FF ESR 128 one, since the branch name for floorp indicates it's based on ESR128:

![Floorp release 11.27.0, 22 commits to ESR128 since this release](https://github.com/user-attachments/assets/11162509-01f4-4425-b0ea-4d7d6017868d)
