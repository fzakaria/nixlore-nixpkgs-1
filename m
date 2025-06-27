From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodiPackages.sendtokodi: fix PYTHON_PATH conflict with Kodi and yt-dlp
Date: Fri, 27 Jun 2025 12:35:05 +0000
Message-ID: <420504.c3012922635@nixpkgs.nixlore.dev>
In-Reply-To: <420504@nixpkgs.nixlore.dev>
References: <420504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420504#issuecomment-3012922635
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrmpf, forgot to take out the propagated Python path in the first version. I've fixed that, which now requires us to also import the `request` Kodi addon as a dependency. Also using a symlink instead of a copy, as proposed by @SuperSandro2000.
