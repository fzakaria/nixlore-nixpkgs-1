From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] centrifugo: 5.4.1 -> 5.4.2
Date: Thu, 18 Jul 2024 22:40:14 +0000
Message-ID: <328252.r2187020257@nixpkgs.nixlore.dev>
In-Reply-To: <328252@nixpkgs.nixlore.dev>
References: <328252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328252#pullrequestreview-2187020257
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM on `aarch64-linux`, not sure why bot couldn’t build the tests.

```
% git rev-parse HEAD
7ede72fd0b1655ab7f3f239357788677e389a25a
% nix build --print-out-paths --print-build-logs --file . centrifugo.tests
/nix/store/a79i8pf2ryc0c4fzgiadcrn5mcy154wg-vm-test-run-centrifugo
/nix/store/s8xisnx8zabvqajr1rcgipy8yvwyhrxy-centrifugo-5.4.2-test-version
```

Reviewed-by: tie <tie@users.noreply.github.com>
