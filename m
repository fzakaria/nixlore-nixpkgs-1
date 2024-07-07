From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.paho-mqtt_2: init at 2.1.0
Date: Sun, 07 Jul 2024 14:31:56 +0000
Message-ID: <325122.c2212470542@nixpkgs.nixlore.dev>
In-Reply-To: <325122@nixpkgs.nixlore.dev>
References: <325122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325122#issuecomment-2212470542
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I'm very confused about what we're doing with `asyncio-mqtt`, as it appears to have merged with `aiomqtt`.

I think we can yeet asyncio-mqtt and its only consumer aiomysensors. Home Assistant uses pymysensors in the meantime.
