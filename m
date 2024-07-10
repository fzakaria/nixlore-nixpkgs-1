From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Wed, 10 Jul 2024 17:44:37 +0000
Message-ID: <324693.c2221104080@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2221104080
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, uh, OfBorg has been trying to build Xen on `aarch64-darwin` for over a day now. I assumed it wouldn't do that, as Xen does not compile on anything but `x86_64-linux`. Should I do something to skip the darwin builds so this PR doesn't needlessly waste CI resources?

Is the `meta.platforms` set?
