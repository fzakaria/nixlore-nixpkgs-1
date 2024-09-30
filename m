From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: private-gpt: tensorflow-2.13.0 not supported for interpreter python3.12
Date: Mon, 30 Sep 2024 09:51:39 +0000
Message-ID: <345475.c2382654113@nixpkgs.nixlore.dev>
In-Reply-To: <345475@nixpkgs.nixlore.dev>
References: <345475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345475#issuecomment-2382654113
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, unfortunately, we have an outdated version of `tensorflow` in nixpkgs.
Nobody  seems to have the necessary time and/or skills to tackle this highly non-trivial task.

In the meantime, we can maybe pin `private-gpt`'s python to 3.11, but this is a flaky, short-term solution.
I don't know for how long 3.11 will be supported.

At some point, we might just use the binary version of `tensorflow` by default `tensorflow-bin`.
