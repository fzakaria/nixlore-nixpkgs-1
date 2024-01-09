From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Systemd: cosmetic modifications
Date: Tue, 09 Jan 2024 15:13:40 +0000
Message-ID: <271085.c1883236559@nixpkgs.nixlore.dev>
In-Reply-To: <271085@nixpkgs.nixlore.dev>
References: <271085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271085#issuecomment-1883236559
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason I'm kind of against this is that https://github.com/NixOS/nixpkgs/pull/265951 will change much of this again. For example, many of the `mesonBool` options will have to be converted to `mesonEnable`. It seems like a lot of churn to rebase the systemd-255 PR onto these changes. It's probably easier to first merge systemd 255 and then do this refactor.
