From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limesurvey: drop default encryption key and nonce
Date: Thu, 27 Jun 2024 21:47:07 +0000
Message-ID: <322585.c2195713826@nixpkgs.nixlore.dev>
In-Reply-To: <322585@nixpkgs.nixlore.dev>
References: <322585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322585#issuecomment-2195713826
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can manipulate the `limesurveyConfig` we create in order to load the config and the credentials without touching the generation. I have a working change here if you want to take a look: https://github.com/LeSuisse/nixpkgs/commit/7d14d4164fa88f10e873fcbbc999221e51892299

Not our main concern right now but the `services.limesurvey.database.passwordFile` setting is likely broken
