From: "RdrSeraphim" <RdrSeraphim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Tue, 01 Apr 2025 21:10:05 +0000
Message-ID: <391455.c2770693512@nixpkgs.nixlore.dev>
In-Reply-To: <391455@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#issuecomment-2770693512
X-GitHub-Login: RdrSeraphim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update now stores translation data in `lib/vpkedit/i18n` and uses {$XDG_CONFIG_HOME,$HOME/.config}/vpkedit/config.ini for the configuration path. Executables now in /bin properly too. Thanks :)
