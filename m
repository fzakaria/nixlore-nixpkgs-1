From: "MrGeniusProgrammer" <MrGeniusProgrammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] manager-io: init at 24.12.23.1999
Date: Wed, 25 Dec 2024 17:53:04 +0000
Message-ID: <368162.c2561963718@nixpkgs.nixlore.dev>
In-Reply-To: <368162@nixpkgs.nixlore.dev>
References: <368162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368162#issuecomment-2561963718
X-GitHub-Login: MrGeniusProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already a desktop file provided by the AppImage. it is in `${appimageContents}/manager.desktop`. use `appimageTools.extract` to extract appimage contents.
