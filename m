From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cisco Packet Tracer 8 install broken
Date: Sun, 15 Sep 2024 15:46:10 +0000
Message-ID: <291445.c2351648588@nixpkgs.nixlore.dev>
In-Reply-To: <291445@nixpkgs.nixlore.dev>
References: <291445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291445#issuecomment-2351648588
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So can we just.. forcefully un-sign these built-in modules as a workaround? Still won't help with loading external signed modules though..

If you know how to remove the signature from a .pts file with CLI tools, I think that's a decent workaround. I've messed a little with `openssl pkcs12`, but couldn't get it to remove the signature.

But if we can't do it with CLI tools, in theory we could un-sign the modules using packet tracer, and redistribute the those modules. Except similarly to redistributing the .deb, I don't think redistributing the modules is allowed either.
