From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plexamp: fails to launch (wayland, nvidia)
Date: Fri, 02 May 2025 01:58:06 +0000
Message-ID: <400425.c2846132846@nixpkgs.nixlore.dev>
In-Reply-To: <400425@nixpkgs.nixlore.dev>
References: <400425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400425#issuecomment-2846132846
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't fix a problem I can't reproduce, sorry. I would recommend testing this version on a different os since it seems like libEGL (mesa) is causing the crash. If you are mixing stable and unstable packages this could be a problem.
