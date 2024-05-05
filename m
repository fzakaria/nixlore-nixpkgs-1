From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] craftos-pc: reduce closure size, install `.desktop` and icons
Date: Sun, 05 May 2024 17:35:15 +0000
Message-ID: <309113.r2039751590@nixpkgs.nixlore.dev>
In-Reply-To: <309113@nixpkgs.nixlore.dev>
References: <309113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309113#pullrequestreview-2039751590
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good, just a minor improvement that could help catch `nativeBuildInputs` vs. `buildInputs` confusion in the future.
