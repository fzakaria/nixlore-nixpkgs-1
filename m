From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Thu, 30 May 2024 15:09:04 +0000
Message-ID: <303682.c2139861908@nixpkgs.nixlore.dev>
In-Reply-To: <303682@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#issuecomment-2139861908
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I guess this PR does break imgui on darwin....

Well, "breaks" is maybe an overly strong way to put it, given that previously this derivation didn't actually "build" imgui. As I mentioned in the update, clients that prefer the "add_subdirectory" approach can still use `imgui.src`.

I'll try to clean this up rn
