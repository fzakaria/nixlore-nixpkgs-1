From: "xaiyadev" <xaiyadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modules/firefly-iii: dormant cache prevents updating
Date: Mon, 23 Dec 2024 14:45:47 +0000
Message-ID: <346864.c2559834814@nixpkgs.nixlore.dev>
In-Reply-To: <346864@nixpkgs.nixlore.dev>
References: <346864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346864#issuecomment-2559834814
X-GitHub-Login: xaiyadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I have a small update:
- the values in settings are only changed if its completly removed (e.g `settings.DB_CONNECTION = "mysql";` -> removed)
- After that rebuild the system and then enter the new value in (eg. removed -> `settings.DB_CONNECTION = "pgsql";`)

With that the sh script changed and I have it finally up and running

Sad news:
still doesnt work for me with DataDir, so having it right now somewhere else saved sadly
