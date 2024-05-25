From: "SchnozzleCat" <SchnozzleCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Sat, 25 May 2024 14:08:55 +0000
Message-ID: <285941.c2131285808@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2131285808
X-GitHub-Login: SchnozzleCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having some issues with the dependency generation, I just get an empty file for some reason. 
Running `nuget-to-nix` manually on the directory that contains the packages from the restore also returns empty, not sure what I am doing wrong.
