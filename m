From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jupysql: init at 0.10.11
Date: Mon, 08 Jul 2024 10:44:36 +0000
Message-ID: <325279.c2213664066@nixpkgs.nixlore.dev>
In-Reply-To: <325279@nixpkgs.nixlore.dev>
References: <325279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325279#issuecomment-2213664066
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: these packages seem to be building fine for Python 3.11,
but fail for 3.12 due to a check dependency being marked as broken (wasmer).
