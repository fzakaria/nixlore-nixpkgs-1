From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: allow overriding the webapp easily
Date: Sun, 12 Jan 2025 01:36:24 +0000
Message-ID: <373085.c2585536509@nixpkgs.nixlore.dev>
In-Reply-To: <373085@nixpkgs.nixlore.dev>
References: <373085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373085#issuecomment-2585536509
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fsagbuya I somehow missed this in the original PR. We should use `$webapp` instead of `${webapp}` so it can be overridden, and can also symlink it in without Mattermost complaining. The rest is mostly cosmetic and permissions improvements.
