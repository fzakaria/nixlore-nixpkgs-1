From: "Sh3Rm4n" <Sh3Rm4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] litra: init at 2.3.1
Date: Sun, 27 Jul 2025 14:11:39 +0000
Message-ID: <408988.c3124444061@nixpkgs.nixlore.dev>
In-Reply-To: <408988@nixpkgs.nixlore.dev>
References: <408988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408988#issuecomment-3124444061
X-GitHub-Login: Sh3Rm4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've applied the suggestions, updated litra to `2.3.1` and also used hardening flags. `litra-autotoggle` still needs access to the `/dev/` to control the litra device and also check wether a video device did turn on or off.
