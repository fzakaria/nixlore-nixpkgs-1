From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plexamp: fails to launch (wayland, nvidia)
Date: Mon, 21 Apr 2025 01:06:23 +0000
Message-ID: <400425.c2817438687@nixpkgs.nixlore.dev>
In-Reply-To: <400425@nixpkgs.nixlore.dev>
References: <400425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400425#issuecomment-2817438687
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on amd so you're out of luck. It works for me, try to delete your `~/.cache` folder and try again. It could be bad/old shaders, those types of issues happen a lot with programs like vscode that are built on multi-plat frameworks.
