From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: accept a list of extraFlags
Date: Mon, 15 Jul 2024 23:45:24 +0000
Message-ID: <327476.c2229629149@nixpkgs.nixlore.dev>
In-Reply-To: <327476@nixpkgs.nixlore.dev>
References: <327476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327476#issuecomment-2229629149
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably a good idea to update the tests to use the list style given it is the default case with this PR. Should be a minor change, it is currently using `builtins.toString` on an array in the test setup.
