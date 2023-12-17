From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: fix configurePhase with withCuda=true
Date: Sun, 17 Dec 2023 23:54:45 +0000
Message-ID: <275092.c1859330163@nixpkgs.nixlore.dev>
In-Reply-To: <275092@nixpkgs.nixlore.dev>
References: <275092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275092#issuecomment-1859330163
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking for backporting because 1) using `cudaPackages.cudatoolkit` is more or less a bug, 2) this might be broken now on `release-23.11` as well
