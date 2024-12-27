From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.3.1
Date: Fri, 27 Dec 2024 11:43:09 +0000
Message-ID: <354855.c2563614746@nixpkgs.nixlore.dev>
In-Reply-To: <354855@nixpkgs.nixlore.dev>
References: <354855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354855#issuecomment-2563614746
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think a timeout on `x86_64-darwin` ofborg is worth holding this up over. ofborg is separate infrastructure to Hydra and it doesn’t necessarily mean there’ll be issues on the latter. Probably the builder was just overloaded.

BTW, `${lib.getInclude libGL}/include` is the most correct thing here.
