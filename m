From: "Nine-H" <Nine-H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] lollypop: switch youtubeSupport dependency to yt-dlp
Date: Thu, 05 Sep 2024 07:00:13 +0000
Message-ID: <332668.c2330755373@nixpkgs.nixlore.dev>
In-Reply-To: <332668@nixpkgs.nixlore.dev>
References: <332668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332668#issuecomment-2330755373
X-GitHub-Login: Nine-H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lollypop is marked insecure in 24.05 because of the youtube-dl dependency. This patch updates it to yt-dlp, but appears to have been blocked due to a failing test on aarch64-darwin. Given that lollypop is a music library/player app targeting the GNOME DE on linux I think it should be excluded from being built or tested on aarch64-darwin.

yt-dlp is the recommended dependency after this PR was merged upstream in April https://gitlab.gnome.org/World/lollypop/-/merge_requests/1443

Side Note: I'm not sure what the etiquette is for tagging maintainers in GitHub comments or how I would find one, so if anyone sees this please let me know.

Cheers.
