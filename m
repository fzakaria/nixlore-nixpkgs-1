From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: necessity of `meta.mainProgram`
Date: Tue, 16 Jan 2024 14:16:05 +0000
Message-ID: <281276.c1893832956@nixpkgs.nixlore.dev>
In-Reply-To: <281276@nixpkgs.nixlore.dev>
References: <281276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281276#issuecomment-1893832956
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Atemu on this, 

> * For _any package_ that exposes a "main" binary.
>       In this case, even a package like `xterm` (which is a top-level attribute in Nixpkgs called `xterm`), would also be required to set `meta.mainProgram = "xterm"`.

I agree that this is what it should mean. A PR to the contributor docs would be great :)
