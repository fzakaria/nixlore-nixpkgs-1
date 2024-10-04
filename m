From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313: unreproducible `libpython3.13.so.1.0` and `libpython3.13.a`
Date: Fri, 04 Oct 2024 07:38:09 +0000
Message-ID: <346119.c2393035117@nixpkgs.nixlore.dev>
In-Reply-To: <346119@nixpkgs.nixlore.dev>
References: <346119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346119#issuecomment-2393035117
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll test with parallelism 2 just to be sure.

I can confirm the problem persists with cores/parallelism set to 2
