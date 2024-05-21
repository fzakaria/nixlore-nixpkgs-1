From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stalwart-mail module needs a rewrite for version 0.7.0
Date: Tue, 21 May 2024 14:25:00 +0000
Message-ID: <303156.c2122761182@nixpkgs.nixlore.dev>
In-Reply-To: <303156@nixpkgs.nixlore.dev>
References: <303156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303156#issuecomment-2122761182
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, since migrating to stalwart >= 0.7 requires some manual migration in any case,
would it be worth setting the default database type to rocksdb instead of sqlite in the module?
