From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gittyup: "Open repository" not working in KDE Plasma 6
Date: Fri, 15 Mar 2024 06:26:21 +0000
Message-ID: <295814.c1999019966@nixpkgs.nixlore.dev>
In-Reply-To: <295814@nixpkgs.nixlore.dev>
References: <295814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295814#issuecomment-1999019966
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gittyup looks like a Qt5 app, and it's using QFileDialog for opening the directory dialog.
