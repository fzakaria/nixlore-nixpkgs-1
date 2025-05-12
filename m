From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mkDerivation rec {} -> mkDerivation (finalAttrs: {})
Date: Mon, 12 May 2025 17:38:37 +0000
Message-ID: <404265.r2834003582@nixpkgs.nixlore.dev>
In-Reply-To: <404265@nixpkgs.nixlore.dev>
References: <404265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404265#pullrequestreview-2834003582
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The issue with overriding where `finalAttrs` in `src` is the same as `rec` isn't resolved yet (see #310373), so I don't really see a point to this.
