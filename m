From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etesync-dav: 0.34.0 -> 0.35.0
Date: Tue, 22 Jul 2025 15:04:35 +0000
Message-ID: <425030.c3103237372@nixpkgs.nixlore.dev>
In-Reply-To: <425030@nixpkgs.nixlore.dev>
References: <425030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425030#issuecomment-3103237372
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently there are more issues with radicale versions more recent than 3.3.1 that only show up when trying to add calendar events. Using a derivation-local version override to force 3.3.1 fixes that, so I'll add that when I find a moment.
