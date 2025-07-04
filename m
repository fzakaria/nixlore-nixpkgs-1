From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bookstack: new module issues with mandatory DB_PASSWORD_FILE option
Date: Fri, 04 Jul 2025 14:29:46 +0000
Message-ID: <422234.c3036502728@nixpkgs.nixlore.dev>
In-Reply-To: <422234@nixpkgs.nixlore.dev>
References: <422234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422234#issuecomment-3036502728
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HritwikSinghal the app key should behave similarly across laravel, I think. Laravel just requires a 32 character string here. "TestTestTestTestTestTestTestTest" is a perfectly valid app key. [Firefly-iii uses it for testing as well.](https://github.com/firefly-iii/firefly-iii/blob/01a9ecccacfd7bf89afc3e8bdf1cf5d0cbd48c43/.env.testing#L4)
