From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Exegol update 4.3.1 to 4.3.8
Date: Sat, 19 Oct 2024 23:02:28 +0000
Message-ID: <345103.r2379779069@nixpkgs.nixlore.dev>
In-Reply-To: <345103@nixpkgs.nixlore.dev>
References: <345103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345103#pullrequestreview-2379779069
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@charB66  Could you please add `xorg.xhost` for X11 windows sharing, as this does not work under Wayland hosts where `xorg.xhost` is not installed by default at the moment.
