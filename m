From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunar-client: migrate to by-name and add updateScript
Date: Sun, 05 Nov 2023 22:05:13 +0000
Message-ID: <263015.c1793859833@nixpkgs.nixlore.dev>
In-Reply-To: <263015@nixpkgs.nixlore.dev>
References: <263015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263015#issuecomment-1793859833
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was trying my hardest to see if `update-source-version` could be used instead of `sed`ing around in the package file, but it can't handle `appimageTools.wrapType2` -> `appimageTools.wrapAppImage` -> `buildFHSEnv` not setting a `version` 🙁.

yeah, I spent quite lots of time trying that already
