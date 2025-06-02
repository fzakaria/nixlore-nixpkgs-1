From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 14:17:56 +0000
Message-ID: <413207.c2930951027@nixpkgs.nixlore.dev>
In-Reply-To: <413207@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#issuecomment-2930951027
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You mean across different packages? I used the wiki entry as a kind of guide: https://wiki.nixos.org/wiki/Packaging/Binaries
> 
> But in the guide it doesn't set it explicitly for the first example, have you tried that?

Yeah, but then it complained about not finding the file. I have to explicitly tell it to find it. I also just checked `stdenv.cc.cc` and in its `lib` it contains also `libgcc_s.so.1`. This is kinda weird 👀 

**EDIT**: I also tried to switch from `stdenvNoCC` to `stdenv`, but no luck either...
