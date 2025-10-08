From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Wed, 08 Oct 2025 12:08:14 +0000
Message-ID: <394444.c3381211268@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3381211268
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't really have the capacity to do that right now, and we've done a lot of builds locally (I've personally verified all of kdePackages and everything up to the default graphical ISO).

Well, in this case, maybe we don't need to make cmake 4 the default, right before branch-off. This is not a security update!

The ecosystem will catch up by itself anyway, as upstream packages migrate to cmake 4. Dropping the responsibility to fix builds onto nixos maintainers can only exacerbate our capacity problems, especially since we will often lack the domain knowledge to be able to port per-project cmake files. 

So just dropping this in and leaving everyone to deal with the fallout it is not responsible way to do this and I'd ask you to do better in the future.
