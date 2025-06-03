From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgmatic: do not use pg_dumpall when a format is set
Date: Tue, 03 Jun 2025 18:04:51 +0000
Message-ID: <413251.c2936553237@nixpkgs.nixlore.dev>
In-Reply-To: <413251@nixpkgs.nixlore.dev>
References: <413251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413251#issuecomment-2936553237
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bct Would you be able to open a PR with the addition to PATH like you're suggesting? I'm wondering whether `sudo` would actually work fine there, and am no longer using borgmatic myself so I don't have any way to test it, but it'd likely be the best option.
