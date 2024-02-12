From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: 0.21.2 -> 0.21.3
Date: Mon, 12 Feb 2024 06:00:22 +0000
Message-ID: <288055.c1938102514@nixpkgs.nixlore.dev>
In-Reply-To: <288055@nixpkgs.nixlore.dev>
References: <288055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288055#issuecomment-1938102514
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the pam modile depends on gnome-keyring-daemon program so it might create a cyclic dependency if we enable it for GNOME 47.
