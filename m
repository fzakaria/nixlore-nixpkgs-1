From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cisco Packet Tracer 8 install broken
Date: Tue, 22 Oct 2024 13:32:32 +0000
Message-ID: <291445.c2429301355@nixpkgs.nixlore.dev>
In-Reply-To: <291445@nixpkgs.nixlore.dev>
References: <291445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291445#issuecomment-2429301355
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @griffi-gh !

Yep, it segfaults for me too with an unsigned PT INTERNAL module.

I'll test previous versions too to see where this issue first happened.

I already tried to look into the binary with Ghidra/IDA, found the "Unable to deserialize" string but wasn't sure how to continue from there. Maybe someone smarter could reverse engineer it?
