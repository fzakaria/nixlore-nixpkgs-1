From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: broken on x86_64-darwin
Date: Sun, 18 May 2025 02:50:01 +0000
Message-ID: <408192.c2888727912@nixpkgs.nixlore.dev>
In-Reply-To: <408192@nixpkgs.nixlore.dev>
References: <408192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408192#issuecomment-2888727912
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should be fixed by this upstream commit (which isn't in a release yet): https://github.com/containers/podman/commit/db65baaa215b68d73996ca17dd8c596901ab8bdb
