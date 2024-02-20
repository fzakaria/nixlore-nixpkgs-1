From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_20: init at 2.20.5; nixVersions.unstable: 2.19 -> 2.20
Date: Tue, 20 Feb 2024 13:51:58 +0000
Message-ID: <285264.c1954260510@nixpkgs.nixlore.dev>
In-Reply-To: <285264@nixpkgs.nixlore.dev>
References: <285264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285264#issuecomment-1954260510
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix should run those tests

We did, but our Nixpkgs pin lagged behind the fileset additions. Fix in https://github.com/NixOS/nix/pull/9900

-------- Original Message --------
On 20 Feb 2024, 10:58, Sandro wrote:

> Maybe nix should run those tests, so that in the future those regressions are not only noticed after a release and the bump in nixpkgs.
>
> —
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/pull/285264#issuecomment-1953855817), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AADZGP5STGISGQ6D5A2TRULYURXTXAVCNFSM6AAAAABCS7ZLJSVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTSNJTHA2TKOBRG4).
> You are receiving this because you commented.Message ID: ***@***.***>
