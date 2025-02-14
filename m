From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Fri, 14 Feb 2025 09:02:34 +0000
Message-ID: <381862.c2658665915@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2658665915
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Fetching

For the goal of making `nix-community/nixpkgs.lib` obsolete, we can implement efficient subdirectory fetching in Nix.
Both the `git` and `github` fetchers can implement this efficiently. It just hasn't been a priority, as `nixpkgs/lib` appears to be the "only" use case, but this is probably just an information problem regarding what people think _can_ be done.
Now you know :)
