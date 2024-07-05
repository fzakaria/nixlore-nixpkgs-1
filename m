From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 2.14.17 -> 3.0.12
Date: Fri, 05 Jul 2024 19:14:51 +0000
Message-ID: <324551.c2211310041@nixpkgs.nixlore.dev>
In-Reply-To: <324551@nixpkgs.nixlore.dev>
References: <324551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324551#issuecomment-2211310041
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![Screenshot_20240705_112523](https://private-user-images.githubusercontent.com/7755101/346168156-4530db65-11f6-4fed-82b4-315142f197ed.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjAyMDcwODEsIm5iZiI6MTcyMDIwNjc4MSwicGF0aCI6Ii83NzU1MTAxLzM0NjE2ODE1Ni00NTMwZGI2NS0xMWY2LTRmZWQtODJiNC0zMTUxNDJmMTk3ZWQucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI0MDcwNSUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNDA3MDVUMTkxMzAxWiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9NDYwNjFlYTA3YWU2NmFhZTFhOTE4MTQ5ZjdiZDEwMGE4YzM1NDU1YjNjODM1NGJmYTY3ZGQ2OTJmZjg1ZGVmNCZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QmYWN0b3JfaWQ9MCZrZXlfaWQ9MCZyZXBvX2lkPTAifQ.RyRo1n3L0VFcQJGfs-_RYZedgdKstQo52oYhXhVi9Ik)
> 
> 😭
> 
> i'm impacted by this and this is very detrimental to my workflow... (as a temporary workaround ... app image here we come?)
> 
> but i can't suggest that we force a major upgrade on users during the `24.05` cycle unless for security reasons... that doesn't seem right so we can let users pull down an unstable channel/flake input on top of their stable channel/flake input, or, we can offer `joplin-desktop-2_4` and `joplin-desktop_3_0`...
> 
> not sure what we expect is the most desirable option here - what is upstream planning to do with `2.x` series? if they are entirely abandoning it then this is not great as `joplin` can be a security issue if you use it with any cloud stuff
> 
> of course some people can use it without any cloud stuff at all and then i guess they are probably ok to do whatever
> 
> many questions... 🤔

I feel you, and we should think about this. But there is a certain practicality to this. The damage, I suppose, for most users is already done, and I'm not sure if you can go back to a 2.x database easily to mitigate it.

Would be interesting to know how other distributions handle this.
