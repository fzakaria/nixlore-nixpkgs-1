From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwjs, nwjs084: added versioning for the nwjs package
Date: Sun, 12 May 2024 16:43:09 +0000
Message-ID: <310809.c2106310854@nixpkgs.nixlore.dev>
In-Reply-To: <310809@nixpkgs.nixlore.dev>
References: <310809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310809#issuecomment-2106310854
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the general idea is fine, but it also leaves me with some questions. Wouldn't it be better if the package was built from scratch? Because nwjs uses chromium it's susceptible to some of the same vulnerabilities as chrome and by keeping the old binaries as an option we would have to determine which is vulnerable to what CVE and to my knowledge we wouldn't be able to patch those.

*Edit:*
Another thought if we build from scratch wouldn't it be a better solution to use a flag to enable compilation with ffmpeg instead of using the prebuilt? (Addressing #310810)
