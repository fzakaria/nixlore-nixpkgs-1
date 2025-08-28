From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: refactor ffmpeg dependency as option to support more presets
Date: Thu, 28 Aug 2025 22:09:17 +0000
Message-ID: <407750.c3235099905@nixpkgs.nixlore.dev>
In-Reply-To: <407750@nixpkgs.nixlore.dev>
References: <407750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407750#issuecomment-3235099905
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause is that we patch ffmpeg-headless as the `default` option, which wouldn't point to anything sensible otherwise. We would need to override the package to resolve the duplication.
