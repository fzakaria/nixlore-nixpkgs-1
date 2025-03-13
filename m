From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Thu, 13 Mar 2025 07:40:57 +0000
Message-ID: <368929.c2720252076@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#issuecomment-2720252076
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That will use your system nixpkgs. Try `nix-build -A albyhub` at the root of your nixpkgs checkout. (I also get that error, not just ofborg)

ofborg always schedules for all platforms, if no changes apply to a platform the job will be skipped once evaluated.
