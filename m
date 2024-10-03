From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dkjson
Date: Thu, 03 Oct 2024 23:11:55 +0000
Message-ID: <345965.c2392491316@nixpkgs.nixlore.dev>
In-Reply-To: <345965@nixpkgs.nixlore.dev>
References: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965#issuecomment-2392491316
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like this was fixed in #345767, but it will come back again the next time the luarocks package updater is executed. It keeps resetting it back to the broken hash.
> 
> I don't think we should close this issue until it's fixed in the updater.

why does this happen? why it resets to the broken hash, i've had problems with dkjson a couple of times, but still don't understand why...
