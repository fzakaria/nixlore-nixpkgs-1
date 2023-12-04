From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshx: update, split component and add web to sshx-server
Date: Mon, 04 Dec 2023 14:18:05 +0000
Message-ID: <271881.c1838732011@nixpkgs.nixlore.dev>
In-Reply-To: <271881@nixpkgs.nixlore.dev>
References: <271881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271881#issuecomment-1838732011
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update is indeed a shame. The benefit is not repeating ourselves and reducing closure size and making the src and version consistent. I will look into making a working updater script for this.
