From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: remove `hwclock -s` invocation
Date: Tue, 26 Nov 2024 15:50:24 +0000
Message-ID: <359309.c2501221408@nixpkgs.nixlore.dev>
In-Reply-To: <359309@nixpkgs.nixlore.dev>
References: <359309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359309#issuecomment-2501221408
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Do you know why this only broke for some use cases of `runInLinuxVM`? e.g. `nixosTests.systemd-boot.*` (due to `useBootLoader = true;` using `make-disk-image.nix` in a way that uses `runInLinuxVM`).
