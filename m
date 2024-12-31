From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Tue, 31 Dec 2024 23:48:08 +0000
Message-ID: <348396.c2566756936@nixpkgs.nixlore.dev>
In-Reply-To: <348396@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#issuecomment-2566756936
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I'm sorry if I broke anything here.

I think the lack of a proper log could also be due to the hardcoded `no-stdout-log`.

I tested a few element calls in different network scenarios and all seem to have worked without any turn usage on my end.
