From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: cannot set `hvac_mode` to get the value `"off"` in the configuration
Date: Mon, 11 Nov 2024 20:55:15 +0000
Message-ID: <354839.c2469005615@nixpkgs.nixlore.dev>
In-Reply-To: <354839@nixpkgs.nixlore.dev>
References: <354839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354839#issuecomment-2469005615
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this may be fixed by #348098 - it upgrades `remarshal` past 0.18 where it changed to using YAML 1.2, which no longer treats "on" / "off" as booleans.

What version of nixpkgs are you on @itepastra?
