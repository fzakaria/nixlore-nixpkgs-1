From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyxt-gtk: add `-f` flag to rm operation
Date: Tue, 23 Jan 2024 04:30:26 +0000
Message-ID: <282996.r1837838272@nixpkgs.nixlore.dev>
In-Reply-To: <282996@nixpkgs.nixlore.dev>
References: <282996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282996#pullrequestreview-1837838272
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is a good idea because it makes `runPhase installPhase` in a `nix-shell` work without prompting for removal.

Reviewed-by: hraban <hraban@users.noreply.github.com>
