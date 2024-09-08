From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy-bandcamp / python3-urllib3: connect to bandcamp.com gets error 403
Date: Sun, 08 Sep 2024 11:38:26 +0000
Message-ID: <332223.c2336652300@nixpkgs.nixlore.dev>
In-Reply-To: <332223@nixpkgs.nixlore.dev>
References: <332223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332223#issuecomment-2336652300
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using https://gist.github.com/woffs/083f57f6cd0f4bfe49a6e97e1eb2ed60 and
`
extensionPackages = with pkgs; [ (mopidy-bandcamp.overrideAttrs (o: { patches = ./bandcamp.patch; })) ];
`
