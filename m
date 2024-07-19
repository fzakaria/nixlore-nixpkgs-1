From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefly-iii-setup fails with incorrect cipher or incorrect key length
Date: Fri, 19 Jul 2024 10:33:29 +0000
Message-ID: <328395.c2238867295@nixpkgs.nixlore.dev>
In-Reply-To: <328395@nixpkgs.nixlore.dev>
References: <328395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328395#issuecomment-2238867295
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@litchipi Can you retry this with the app key "TestTestTestTestTestTestTestTest"? Akaik it needs to be 32 characters.

Edit: I remembered correctly (https://github.com/firefly-iii/firefly-iii/blob/f52978e71fb3d97cf24e1ae412f0f685dfe531eb/.env.example#L19). It is also mentioned as part of the [option description](https://search.nixos.org/options?channel=24.05&show=services.firefly-iii.settings.APP_KEY_FILE&from=0&size=50&sort=relevance&type=packages&query=services.firefly-iii).
