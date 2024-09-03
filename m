From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth stopped showing presumable after the systemd 256 update
Date: Tue, 03 Sep 2024 01:31:54 +0000
Message-ID: <332812.c2325446810@nixpkgs.nixlore.dev>
In-Reply-To: <332812@nixpkgs.nixlore.dev>
References: <332812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332812#issuecomment-2325446810
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Do you think you could bisect the commits between nixpkgs' plymouth version and that one to find which one fixes it? We might want to include it as a patch in nixpkgs. Looking at the git log, my first suspicion is this one [c06ee92bafc586d20710c39a6f0d38651b769ffd](https://gitlab.freedesktop.org/plymouth/plymouth/-/commit/c06ee92bafc586d20710c39a6f0d38651b769ffd)
