From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-desktop: init at 2.6.0
Date: Mon, 05 Feb 2024 08:32:45 +0000
Message-ID: <286446.c1926457803@nixpkgs.nixlore.dev>
In-Reply-To: <286446@nixpkgs.nixlore.dev>
References: <286446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286446#issuecomment-1926457803
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this app is based on electron, I'd expect it to run on all platforms electron supports. We probably should build this package in the same way as [the upstream workflow](https://github.com/lyswhut/lx-music-desktop/blob/959e11b77cf6df40e2682ce486b7c275568f435b/.github/workflows/release.yml#L153), instead of unpacking deb packages.
