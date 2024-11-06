From: "Tofandel" <Tofandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.6.57+ io_uring stall ("yarn install takes indefinitely")
Date: Wed, 06 Nov 2024 16:08:15 +0000
Message-ID: <353709.c2460188977@nixpkgs.nixlore.dev>
In-Reply-To: <353709@nixpkgs.nixlore.dev>
References: <353709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353709#issuecomment-2460188977
X-GitHub-Login: Tofandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's hardcoded in yarn berry: https://github.com/yarnpkg/berry/blob/f59bbf9f3828865c14b06a3e5cc3ae284a0db78d/packages/yarnpkg-core/sources/nodeUtils.ts#L26

Btw if you are not using yarn berry (which is 95% of the users of yarn) then getReport is not used at all either
