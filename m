From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] widevine-cdm: add aarch64 support
Date: Fri, 14 Feb 2025 09:45:14 +0000
Message-ID: <343393.c2658767277@nixpkgs.nixlore.dev>
In-Reply-To: <343393@nixpkgs.nixlore.dev>
References: <343393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343393#issuecomment-2658767277
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sanderhollaar E100 is what I get on netflix with the inferior linux useragent, so it looks like we're on a good track!

Doh, `chromium --ozone-platform=wayland --user-agent="Mozilla/5.0 (X11; CrOS aarch64 15236.80.0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/109.0.5414.125 Safari/537.36"` works! :partying_face:
