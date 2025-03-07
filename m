From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firefox-{devedition, beta}-unwrapped
Date: Fri, 07 Mar 2025 15:23:01 +0000
Message-ID: <387606.c2706727644@nixpkgs.nixlore.dev>
In-Reply-To: <387606@nixpkgs.nixlore.dev>
References: <387606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387606#issuecomment-2706727644
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Umm, I think I still have many things to learn about nixos. May I ask one more question, isn't the wrapped version the binary file that nixos fetched from the server? I dont think I've ever seen it compiling it. And if the binary doesnt exist in the server then why does it fetch the source?
> 
> Does it fetch the source until someone builds and uploads the binary to the server?

There's a binary version and a source version. `-bin` suffixed packages are usually just artifacts fetched. Usually you won't see a compiled version build because it gets built by a CI system that caches the resulting build for you to download.
