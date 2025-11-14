From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: bind /nix as read-write
Date: Fri, 14 Nov 2025 11:32:15 +0000
Message-ID: <381032.c3532311572@nixpkgs.nixlore.dev>
In-Reply-To: <381032@nixpkgs.nixlore.dev>
References: <381032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381032#issuecomment-3532311572
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think using FHSEnv in this manner could be a supported use-case but I'd then rather like to see a builder that bind-mounts all required rw paths like shown above.
