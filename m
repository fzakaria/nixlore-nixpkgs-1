From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLMakie.jl fails to precompile / Graphics wont work
Date: Thu, 31 Oct 2024 23:31:52 +0000
Message-ID: <350790.c2451017338@nixpkgs.nixlore.dev>
In-Reply-To: <350790@nixpkgs.nixlore.dev>
References: <350790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350790#issuecomment-2451017338
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait! According to this thread, https://discourse.julialang.org/t/installing-glmakie-on-linux-fails/116468/13, unset `$WAYLAND_DISPLAY` and setting `$DISPLAY` actually works!
