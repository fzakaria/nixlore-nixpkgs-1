From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Avoid top-level `with ...;` in `pkgs/development/node-packages`
Date: Thu, 28 Mar 2024 20:12:57 +0000
Message-ID: <299236.c2026030089@nixpkgs.nixlore.dev>
In-Reply-To: <299236@nixpkgs.nixlore.dev>
References: <299236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299236#issuecomment-2026030089
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the general advice how to find people involved: https://nix.dev/contributing/how-to-get-help In this case, it's `git blame`.

>  it's pretty frustrating to navigate the implicit and tacit "ownership" in nixpkgs

I feel you. I'm fighting this lack of explicit structure on many fronts. It's a bit of a historical thing that the ecosystem is slowly growing out of, with the help of people like you.

> there's a strong pressure to have that status quo remain, without ever arguing for it on its own merits.

That is probably only a perception. The reason for such an impression is that the maintainer density and availability is actually very low, because the code base is so enormous. Also, there are many other problems to solve, where a lot more people are actively engaging. Then there's a collective memory of exhausting debates about style and structure, which, I think, in part could only go down the way it did because ownership and responsibility was never clearly delineated. Therefore I can imagine that there are quite a few people who just don't want to get into in that sort of thing any more. And finally, taking ownership of load bearing Nixpkgs code will expose you to a flood of notifications, not many will  volunteer for that.

I'm certainly in that demographic, and I'm very careful not to get drawn into time-consuming debates or taking on responsibilities I can't follow through with. Concretely, I don't want to own up breakages such a change would cause, I don't have that kind of time.
