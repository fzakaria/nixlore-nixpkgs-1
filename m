From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2/iaito: 5.8.8 -> 5.9.0
Date: Sat, 06 Apr 2024 12:08:42 +0000
Message-ID: <301660.c2041065199@nixpkgs.nixlore.dev>
In-Reply-To: <301660@nixpkgs.nixlore.dev>
References: <301660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301660#issuecomment-2041065199
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, apparently x86_64-darwin failure is new
> 
> @NixOS/darwin-maintainers does this looks like something with a standard easy fix?

`THREAD_CONVERT_THREAD_STATE_TO_SELF` was added in 11.0. Since it appears upstream intends to support older versions, the easiest fix (assuming no other issues) would be to define it to 1 to match the definition in the headers.
