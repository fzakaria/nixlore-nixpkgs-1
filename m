From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 24.06.3 -> 24.11
Date: Sat, 07 Dec 2024 22:38:43 +0000
Message-ID: <361951.c2525331567@nixpkgs.nixlore.dev>
In-Reply-To: <361951@nixpkgs.nixlore.dev>
References: <361951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361951#issuecomment-2525331567
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I was able to reproduce it exactly like you did. First, it failed after 1.6k tries and during some high CPU usage, it failed after 400 tires. I also created an issue upstream: https://github.com/ankitects/anki/issues/3619
