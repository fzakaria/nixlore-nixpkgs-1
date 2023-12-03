From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zammad: 5.1.4 -> 6.1.0
Date: Sun, 03 Dec 2023 14:19:41 +0000
Message-ID: <269469.r1761249484@nixpkgs.nixlore.dev>
In-Reply-To: <269469@nixpkgs.nixlore.dev>
References: <269469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269469#pullrequestreview-1761249484
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff looks good, we should post in the [breaking-changes-announcement-for-unstable/](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574?u=janik) and wait two or so days before merging since this release has breaking changes.
But the test still fails for me, now with this error: `error: boost::bad_format_string: format-string is ill-formed` did you experience the same?
