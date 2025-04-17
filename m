From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdarr-server: init at 2.25.01
Date: Thu, 17 Apr 2025 06:57:36 +0000
Message-ID: <344525.c2811981118@nixpkgs.nixlore.dev>
In-Reply-To: <344525@nixpkgs.nixlore.dev>
References: <344525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344525#issuecomment-2811981118
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I get it almost to work. Only one problem left.
The node runs now smooth (with the latest release from Tdarr, see [here](https://github.com/HaveAGitGat/Tdarr/issues/1179)). But the server still has one issue ([here](https://github.com/HaveAGitGat/Tdarr/issues/1182)). I don't think this is due to Nix. I can share my two nix files here if desired.

I modified it a lot because the ones that I posted here and the ones from the PR are outdated and I think there not all cases covered.
