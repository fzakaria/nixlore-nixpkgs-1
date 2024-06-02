From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-icon-theme: 46.0 -> 46.2
Date: Sun, 02 Jun 2024 15:58:45 +0000
Message-ID: <316416.c2143911679@nixpkgs.nixlore.dev>
In-Reply-To: <316416@nixpkgs.nixlore.dev>
References: <316416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316416#issuecomment-2143911679
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per [icon-theme-spec](https://gitlab.freedesktop.org/xdg/default-icon-theme/-/commit/cfaec5f37300746951674dc86429ca9f892ca542) `adwaita-icon-theme` should probably just propagate `adwaita-icon-theme-legacy` so the `hicolor-icon-theme` [setup-hook](https://github.com/NixOS/nixpkgs/blob/3a66eb126954eba9d301949d7cbe2e59210d1004/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh#L31C40-L31C48) picks it up, though I don't know if GNOME devs [reach agreement](https://gitlab.freedesktop.org/xdg/default-icon-theme/-/merge_requests/5#note_2422224) on it :shrug:
