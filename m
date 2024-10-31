From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/home-assistant:_I_can't_parse_a_string_in_=E2=80=9Cui?= =?utf-8?q?=5Flovelace.yaml=E2=80=9D_with_an_exclamation_mark_in_it.?=
Date: Thu, 31 Oct 2024 20:53:52 +0000
Message-ID: <352651.c2450798081@nixpkgs.nixlore.dev>
In-Reply-To: <352651@nixpkgs.nixlore.dev>
References: <352651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352651#issuecomment-2450798081
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the problem is here: [cd3e883/nixos/modules/services/home-automation/home-assistant.nix#L17C5-L17C69](https://github.com/NixOS/nixpkgs/blob/cd3e8833d70618c4eea8df06f95b364b016d4950/nixos/modules/services/home-automation/home-assistant.nix#L17C5-L17C69)

No, that is the solution. The problem is that we only apply that to the homeassistant.yaml.
