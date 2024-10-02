From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 0.7.0 -> 0.7.1
Date: Wed, 02 Oct 2024 10:14:21 +0000
Message-ID: <345890.c2388267168@nixpkgs.nixlore.dev>
In-Reply-To: <345890@nixpkgs.nixlore.dev>
References: <345890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345890#issuecomment-2388267168
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mautrix-signal` only supports the libsignal-ffi package version they've vendored. We just have it in another package. So yes, we must keep the versions in sync, otherwise we're on unknown terrain.

Hence, this should be done in _this_ PR (as part of the mautrix-signal update) in another commit.
