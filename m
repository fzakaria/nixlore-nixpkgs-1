From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: don't include gnome-themes-extra by default
Date: Tue, 16 Jan 2024 22:25:16 +0000
Message-ID: <278941.c1894619354@nixpkgs.nixlore.dev>
In-Reply-To: <278941@nixpkgs.nixlore.dev>
References: <278941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278941#issuecomment-1894619354
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If non-gnome applications have a surprise dependency on `adawaita-dark` for having a dark theme, we should probably add a release note as well mentioning this is no longer installed by default - as much as it's on the software in question to get fixed.
