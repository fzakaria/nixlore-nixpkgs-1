From: "mirtlecn" <mirtlecn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rime-ice: init at 2024.05.21
Date: Sat, 07 Dec 2024 09:00:22 +0000
Message-ID: <342933.c2525040879@nixpkgs.nixlore.dev>
In-Reply-To: <342933@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933#issuecomment-2525040879
X-GitHub-Login: mirtlecn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I am one of the core maintainers of rime-ice.

- rime-ice uses the GPL-3.0-only license, as specified in its README.
- I noticed that the package declaration states rime-data is a dependency of rime-ice, leading to some filename conflicts. In fact, an unmodified rime-ice does not rely on any other input method schemes. It only requires librime (version ≥ 1.85), librime-lua, and a compatible RIME frontend (e.g., ibus or fcitx5). If you choose to modify default.yaml, then rime-prelude would also be needed.
