From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video: refactor runpath resolution
Date: Mon, 06 May 2024 12:13:34 +0000
Message-ID: <309518.c2095876510@nixpkgs.nixlore.dev>
In-Reply-To: <309518@nixpkgs.nixlore.dev>
References: <309518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309518#issuecomment-2095876510
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, makes sense. That's a bit unfortunate though, since it will prompt a full rebuild of OBS, though that's not necessary as long as it can find the library at runtime. Perhaps we can think about integrating it into `pkgs.wrapOBS` instead?
