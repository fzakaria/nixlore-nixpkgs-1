From: "ilikefrogs101" <ilikefrogs101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Fri, 14 Jun 2024 21:51:41 +0000
Message-ID: <285941.c2168808895@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2168808895
X-GitHub-Login: ilikefrogs101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Someone on discord ran into a similar issue and recommended I use `nuget2nix` instead, but I'd rather use the nixpkgs version if possible.

Sorry, I have not been having this issue and cant really help you there

> I could theoretically have different dotnet version in different directories

On 4.3 (at least) anything less then dotnet sdk 8 will not work 



> I heard from the devs that they're planning to merge mono with the main project as a single Godot release. So if this breaks now, it'll probably mean the Godot build will eventually break in the future.

Hmm I see, Ive been trying to get wayland support to work but it really does not want to (and also it makes it fail to run through xwayland at the same time) even though im 99% sure Ive added all the required dependencies

sorry for late replies, Ive been a bit busy lately
