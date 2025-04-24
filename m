From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop-bin(x86_64-linux; aarch64-linux; darwin): 7.47.0 -> 7.52.0; signal-desktop-bin: replace apple emoji sheets
Date: Thu, 24 Apr 2025 18:56:25 +0000
Message-ID: <400945.c2828586677@nixpkgs.nixlore.dev>
In-Reply-To: <400945@nixpkgs.nixlore.dev>
References: <400945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400945#issuecomment-2828586677
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to `7.52.0`, updated the `darwin` package and cleaned up `copy-noto-emoji.py`.

@emilazy I'm not sure how we should explicitly check for the emoji version, did you have something in mind?

@hraban do you mind testing the darwin build?
