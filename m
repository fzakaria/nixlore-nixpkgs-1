From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20230517 -> 20231103
Date: Fri, 08 Dec 2023 23:44:55 +0000
Message-ID: <262271.c1847978293@nixpkgs.nixlore.dev>
In-Reply-To: <262271@nixpkgs.nixlore.dev>
References: <262271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262271#issuecomment-1847978293
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a lot of time to further debug this but indeed this looks like a miscompilation of potentially https://github.com/neomutt/neomutt/blob/main/color/attr.c#L167-L173.

Ideally, someone should take gdb, compile while separating the debug information, break before and verify what's going on. I checked quickly with radare2 to no avail.
