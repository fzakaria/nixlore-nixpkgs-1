From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stunnel: No way to specify SNI configurations for servers
Date: Tue, 06 May 2025 16:02:48 +0000
Message-ID: <397835.c2855132277@nixpkgs.nixlore.dev>
In-Reply-To: <397835@nixpkgs.nixlore.dev>
References: <397835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397835#issuecomment-2855132277
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found a workaround; explicitly setting `accept` to `null` in the service entry will do the Right Thing for SNI.

Do you want to create a PR to fix this? I think either documenting this behavior or making `accept` optional / default-null is probably fine too?

FWIW, I have not used this module in ages and would gladly give up maintainership.
