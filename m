From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua: 0.13.0 -> 0.14.0-dev.5
Date: Tue, 03 Dec 2024 13:25:28 +0000
Message-ID: <361273.c2514552814@nixpkgs.nixlore.dev>
In-Reply-To: <361273@nixpkgs.nixlore.dev>
References: <361273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361273#issuecomment-2514552814
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I agree that the new features are useful, the `-dev` versions are coming out so fast that by the time it gets cached on master a new version is already out.
Also, many new symbols added in a `-dev` version get removed by the time there's a stable version.

My personal opinion is that you should just override your local uiua version until a stable release.

I probably won't merge it, but I won't stop others from deciding to do it, though.
