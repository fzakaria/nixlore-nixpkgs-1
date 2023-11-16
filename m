From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 254.6 -> 255.2
Date: Thu, 16 Nov 2023 08:45:33 +0000
Message-ID: <265951.c1814015315@nixpkgs.nixlore.dev>
In-Reply-To: <265951@nixpkgs.nixlore.dev>
References: <265951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265951#issuecomment-1814015315
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't built this myself yet to check, but the release notes for systemd 255 say that `systemd-cryptsetup` was moved to `$out/bin`, so we'll have to update the path that's pulled from in systemd stage 1.
