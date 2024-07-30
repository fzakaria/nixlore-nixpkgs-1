From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-ucodegen: init at 0-unstable-2017-06-07
Date: Tue, 30 Jul 2024 16:42:41 +0000
Message-ID: <331119.r2208192951@nixpkgs.nixlore.dev>
In-Reply-To: <331119@nixpkgs.nixlore.dev>
References: <331119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331119#pullrequestreview-2208192951
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add the tests in [nixos/tests/all-tests.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/all-tests.nix). See
https://nixos.org/manual/nixos/stable/#sec-call-nixos-test-in-nixos
