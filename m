From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyprland: 1.7.1 -> 1.8.7
Date: Mon, 05 Feb 2024 15:58:44 +0000
Message-ID: <286507.c1927321845@nixpkgs.nixlore.dev>
In-Reply-To: <286507@nixpkgs.nixlore.dev>
References: <286507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286507#issuecomment-1927321845
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The value itself doesn't mean anything in this case, I just named it dummy to make it more obvious. Any attribute you set in a derivation (that isn't used by the derivation itself, e.g. name/src/buildInputs etc.) is passed to the builder as an environment variable, which means that https://github.com/hyprland-community/pyprland/blob/main/pyprland/ipc.py#L14 now resolves successfully.
