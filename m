From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: listenOptions doesn't take effec
Date: Fri, 28 Feb 2025 17:54:29 +0000
Message-ID: <383904.c2691236402@nixpkgs.nixlore.dev>
In-Reply-To: <383904@nixpkgs.nixlore.dev>
References: <383904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383904#issuecomment-2691236402
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Systemd knows something should be restarted but defers it to manual action because it may be disruptive.

Is `nixos-rebuild switch` not generally considered a disruptive operation in and of itself? Or is that just me?
