From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyocera-3500-4500: fix broken download URL
Date: Sat, 23 Nov 2024 18:50:04 +0000
Message-ID: <358536.c2495619506@nixpkgs.nixlore.dev>
In-Reply-To: <358536@nixpkgs.nixlore.dev>
References: <358536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358536#issuecomment-2495619506
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tagging for backporting:

1. Without this fix, the package is completely broken.
2. This fix doesn't change the hash of the source, and nothing other than the source changes, so the output doesn't change.
