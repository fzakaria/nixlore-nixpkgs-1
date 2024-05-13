From: "ilikefrogs101" <ilikefrogs101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Mon, 13 May 2024 09:49:10 +0000
Message-ID: <285941.c2107130108@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2107130108
X-GitHub-Login: ilikefrogs101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need to modify the hash in fetchFromGithub (the way I do it, correct me if im wrong, is delete the hash, start a build then paste in whatever it finds but there is a chance that is a terrible way to do it lol)
