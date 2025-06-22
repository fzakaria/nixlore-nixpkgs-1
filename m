From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 22 Jun 2025 15:46:38 +0000
Message-ID: <394621.c2994285239@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#issuecomment-2994285239
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone an idea why the npm run build suddenly started failing with a newer version of nixpkgs?

It seems like adding typescript,ignoreBuildErrors to nextConfig in next.config.mjs seem to give a different error message, but still fails.

I also can not bisect since this rebuilds nodejs first.
