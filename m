From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: fails to start at aarch64-linux
Date: Tue, 14 May 2024 17:32:14 +0000
Message-ID: <295363.c2110770170@nixpkgs.nixlore.dev>
In-Reply-To: <295363@nixpkgs.nixlore.dev>
References: <295363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-2110770170
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why K3s tests for `aarch64-linux` aren't failing in nixpkgs?

I have just executed your test (k3s-aarch64 repository) on a Raspberry Pi 4 and I cannot reproduce issue.

I don't see a special configuration in my Raspberry Pi 4 host system to justify the difference.

Maybe there is a difference in how your host system (that is Darwin based) that is affecting things?
Can you test it in some non-Darwin hosted Linux, instead?

Maybe a VM from cloud?
