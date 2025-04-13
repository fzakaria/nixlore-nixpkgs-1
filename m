From: "TheCataliasTNT2k" <TheCataliasTNT2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: defaults are mostly ignored
Date: Sun, 13 Apr 2025 13:45:51 +0000
Message-ID: <396949.c2799959567@nixpkgs.nixlore.dev>
In-Reply-To: <396949@nixpkgs.nixlore.dev>
References: <396949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396949#issuecomment-2799959567
X-GitHub-Login: TheCataliasTNT2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your reply!

I searched for "acmeRoot" in my files before and did not set it in any file.
What is the "best way", to generate certs by dns?
Setting "acmeRoot" to "null" for each domain?
I did that and it works, but I hope there is a "general way" to do this for all domains at once.

[This](https://nixos.wiki/wiki/ACME) does not mention any of this. Is there any additional documentation?
