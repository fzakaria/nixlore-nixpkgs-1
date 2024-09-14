From: "rathmerdominik" <rathmerdominik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gotenberg Core dumped on service start
Date: Sat, 14 Sep 2024 05:30:48 +0000
Message-ID: <341605.c2350849517@nixpkgs.nixlore.dev>
In-Reply-To: <341605@nixpkgs.nixlore.dev>
References: <341605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341605#issuecomment-2350849517
X-GitHub-Login: rathmerdominik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any more logs from the Gotenberg service? Or is the coredump all that's available?

Sadly that is all.
The service log literally doesn't say *anything*.
There you only see that the service started and immediately exited.

This log i got by typing ```sudo journalctl -xef```
