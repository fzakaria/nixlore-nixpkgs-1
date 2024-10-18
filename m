From: "hackerncoder" <hackerncoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/bind: harden systemd service
Date: Fri, 18 Oct 2024 15:34:09 +0000
Message-ID: <349548.c2422743659@nixpkgs.nixlore.dev>
In-Reply-To: <349548@nixpkgs.nixlore.dev>
References: <349548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349548#issuecomment-2422743659
X-GitHub-Login: hackerncoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remembered correctly that bind wants to write files next to zone files (for example the journal), in which case ReadWritePaths needs the folder. I am not sure what is the best way to do that in the nix language.
