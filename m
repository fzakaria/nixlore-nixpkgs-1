From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/stalwart-mail: Add test for server version >= 0.7
Date: Tue, 21 May 2024 19:12:17 +0000
Message-ID: <313096.c2123278073@nixpkgs.nixlore.dev>
In-Reply-To: <313096@nixpkgs.nixlore.dev>
References: <313096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313096#issuecomment-2123278073
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't check, but the `passthru.tests` of the corresponding packages might also need to be updated to reference their respective NixOS tests.

The passthru.tests will run always the stalwart-mail test for both packages, hope that's fine :)
