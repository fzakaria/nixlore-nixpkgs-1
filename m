From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikiman: package sources
Date: Fri, 06 Jun 2025 01:24:23 +0000
Message-ID: <414346.rc2131260783@nixpkgs.nixlore.dev>
In-Reply-To: <414346.rc2130599167@nixpkgs.nixlore.dev>
References: <414346@nixpkgs.nixlore.dev> <414346.rc2130599167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414346#discussion_r2131260783
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wikiman/update.nu b/pkgs/by-name/wi/wikiman/update.nu

Nothing a little `xargs -I{} sh -c 'printf "{\"name\": \"xyz\", \"url\": \"%s\", \"hash\": \"%s\"}" "$(frobulate {})" "$(frobulate2 {})"'` can't fix 😆 I think I did something like that here: https://github.com/dtomvan/nixpkgs/blob/a1e5499e518356ecdb72e5c27cbd83ec08f78e47/pkgs/by-name/el/element-desktop/update.sh#L48
