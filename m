From: "thomasfire" <thomasfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network: Fix cycle dependency causing race of netdev and address configuration
Date: Mon, 02 Dec 2024 03:00:26 +0000
Message-ID: <352523.c2510464008@nixpkgs.nixlore.dev>
In-Reply-To: <352523@nixpkgs.nixlore.dev>
References: <352523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352523#issuecomment-2510464008
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking.

Just rebased and fixed typo `ip link` -> `ip address` in tests.
