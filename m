From: "rwolfson" <rwolfson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Tue, 24 Dec 2024 22:52:22 +0000
Message-ID: <344875.c2561480531@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2561480531
X-GitHub-Login: rwolfson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't, unfortunately. That particular environment variable helped me with the white box in both the older 4.x clients (which work on Arch) and the newer versions, but I didn't successfully connect using one of the newer clients. On the "new" Ubuntu 20.04 client, it failed to try to connect to PCOIP because it observed my OS was not Ubuntu 20.x, and disconnected instantly when connecting to WSP.

There might similarly be another cause at play, but the "file not found" symptom looks similar to one I saw on Arch when `/etc/lsb-release` did not exist. I didn't see a way to point this at another location. I suspect that if it it could be pointed at a file saying the OS is Ubuntu 20.04, it might allow PCOIP connectivity to function.
