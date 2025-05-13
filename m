From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Tue, 13 May 2025 23:09:14 +0000
Message-ID: <406531.r2838193108@nixpkgs.nixlore.dev>
In-Reply-To: <406531@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#pullrequestreview-2838193108
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thanks! Overall, want to merge asap. The only parts I felt any opposition to are `Archs` and the exposure of the complete lib as public api. Synchronization-wise, would be nice to come up with something regarding the `data.nix` comment.

I only briefly glanced at `cuda-packages.nix`, it's getting late on this hemisphere...
