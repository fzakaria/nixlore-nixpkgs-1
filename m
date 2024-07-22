From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.python.pkgs.pytest-homeassistant-custom-component: init at 0.13.147
Date: Mon, 22 Jul 2024 14:58:38 +0000
Message-ID: <329121.c2243172757@nixpkgs.nixlore.dev>
In-Reply-To: <329121@nixpkgs.nixlore.dev>
References: <329121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329121#issuecomment-2243172757
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing `@pytest.mark.asyncio` on the test? Not sure, it's weird.

But upstream doesn't seem to run them either, so not sure they work.
