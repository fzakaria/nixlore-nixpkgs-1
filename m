From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: 0.11.7 -> 0.11.8
Date: Sat, 24 May 2025 18:42:26 +0000
Message-ID: <404237.c2906971608@nixpkgs.nixlore.dev>
In-Reply-To: <404237@nixpkgs.nixlore.dev>
References: <404237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404237#issuecomment-2906971608
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seem to be some issues with the tests again, but I don't understand the logs. Sometimes they seem to pass though, so hydra-check gave me this:
```
✖ (Failed)     stalwart-mail-0.11.8  2025-05-23  https://hydra.nixos.org/build/298204320
✖ (Failed)     stalwart-mail-0.11.8  2025-05-21  https://hydra.nixos.org/build/298149656
✔              stalwart-mail-0.11.8  2025-05-17  https://hydra.nixos.org/build/297483052
✖ (Failed)     stalwart-mail-0.11.8  2025-05-05  https://hydra.nixos.org/build/296486621
```
Because of the failed build I was building stalwart-mail 0.11.8 on my machine and there everything was just fine.

So I'm not sure if this needs any kind of intervention or if the failures were simply random.
