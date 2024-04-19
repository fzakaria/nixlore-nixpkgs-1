From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Fri, 19 Apr 2024 06:28:24 +0000
Message-ID: <290684.c2065847188@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#issuecomment-2065847188
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which version of ICU are you linking? I think they are using outdated one and I’ve read somewhere that dotnet was ignoring newer ones on windows https://github.com/microsoft/icu/issues/129  
On Thu, Apr 18, 2024 at 1:27 PM, David McFarland ***@***.***&gt; wrote:  I've been doing some more investigation into this.  I was hoping I could do something with the mach-o headers instead of DYLD_LIBRARY_PATH to help it find ICU, but I haven't found a way to make it work.

—
Reply to this email directly, view it on GitHub, or unsubscribe.
You are receiving this because you are on a team that was mentioned.Message ID: ***@***.***&gt;
