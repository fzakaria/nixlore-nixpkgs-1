From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evil-helix: init at 20240618
Date: Thu, 04 Jul 2024 12:25:37 +0000
Message-ID: <324544.c2208849914@nixpkgs.nixlore.dev>
In-Reply-To: <324544@nixpkgs.nixlore.dev>
References: <324544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324544#issuecomment-2208849914
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A fork because of `ESC hjkl`? o.Õ

No, the main reason is because Helix follows Kakoune with its `selection -> verb`, while Vim uses the opposite (`verb -> selection`). So instead of Vim's `cw`, you use `wc` (for example, I am not completely sure actually). This messes up your muscle memory a lot.

This project basically changes it, but it is a Work-in-Progress (some things doesn't work as expect, for example `V` does not work for vertical selection).

See for more information: https://github.com/usagi-flow/evil-helix/issues/11. This also shows why it is not possible to just change some keybindings in the `config.toml` file.
