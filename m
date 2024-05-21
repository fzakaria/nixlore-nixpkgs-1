From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/stalwart-mail: Add test for server version >= 0.7
Date: Tue, 21 May 2024 14:45:52 +0000
Message-ID: <313096.c2122805735@nixpkgs.nixlore.dev>
In-Reply-To: <313096@nixpkgs.nixlore.dev>
References: <313096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313096#issuecomment-2122805735
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't check, but the `passthru.tests` of the corresponding packages might also need to be updated to reference their respective NixOS tests.
