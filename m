From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox "toast" desktop notifications don't draw properly
Date: Thu, 15 Feb 2024 01:12:07 +0000
Message-ID: <288236.c1945206903@nixpkgs.nixlore.dev>
In-Reply-To: <288236@nixpkgs.nixlore.dev>
References: <288236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288236#issuecomment-1945206903
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me on sway/mako. Tested with https://www.bennish.net/web-notifications.html.

![image](https://github.com/NixOS/nixpkgs/assets/131599/ba11a583-56a0-4060-a5fb-81e1fa8801ef)

More likely related to whatever fronts your libnotify backend.
