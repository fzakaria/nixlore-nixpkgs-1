From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxpwa : Failed to create icon directory
Date: Sun, 07 Apr 2024 20:55:26 +0000
Message-ID: <301194.c2041606614@nixpkgs.nixlore.dev>
In-Reply-To: <301194@nixpkgs.nixlore.dev>
References: <301194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301194#issuecomment-2041606614
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To solve this issue, I needed to be sure this folder exists : `~/.local/share/icons/hicolor/`

Solution found here : https://github.com/filips123/PWAsForFirefox/issues/59
