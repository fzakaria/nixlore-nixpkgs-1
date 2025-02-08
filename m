From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmp: Portability improvements
Date: Sat, 08 Feb 2025 10:07:19 +0000
Message-ID: <380299.c2644802960@nixpkgs.nixlore.dev>
In-Reply-To: <380299@nixpkgs.nixlore.dev>
References: <380299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380299#issuecomment-2644802960
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * This was working already due to a transitive dependency on `python3`, but it was for the _build_ platform, which means cross compilation failed.
> 
> Should we set `strictDeps` to make sure this doesn't happen in future?

`strictDeps` doesn't actually catch this one. I'm not entirely sure how Python is getting in with it on; there are quite a lot of references to it in the complete build closure.
