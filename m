From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdudess: 2.17 -> 2.18
Date: Sun, 08 Sep 2024 10:33:12 +0000
Message-ID: <340402.r2288500762@nixpkgs.nixlore.dev>
In-Reply-To: <340402@nixpkgs.nixlore.dev>
References: <340402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340402#pullrequestreview-2288500762
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

GUI opens fine and shows the same messages as before:

1. `ERROR: avr-size is missing!`
2. Fails to save configuration when exiting the app, due to trying to write to the Nix store.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
