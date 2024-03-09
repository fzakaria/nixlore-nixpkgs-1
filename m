From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.opencv: fixed build
Date: Sat, 09 Mar 2024 15:04:20 +0000
Message-ID: <293081.c1986879662@nixpkgs.nixlore.dev>
In-Reply-To: <293081@nixpkgs.nixlore.dev>
References: <293081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293081#issuecomment-1986879662
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, think I got it, the error message was related to opencv, not the R package. So I needed to override opencv to build with gtk2 support (thanks to https://stackoverflow.com/a/53757886). That seems to have done the trick, could you test it on your end as well?
