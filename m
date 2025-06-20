From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 0.8.3 -> 0.8.4
Date: Fri, 20 Jun 2025 11:19:19 +0000
Message-ID: <417313.r2945696371@nixpkgs.nixlore.dev>
In-Reply-To: <417313@nixpkgs.nixlore.dev>
References: <417313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417313#pullrequestreview-2945696371
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upstream seems to use libsignal-ffi 0.74.1 according to the release notes.

Also, please swap the commits so that we don't end up in a bisect wiht a mautrix-signal using an outdated libsignal-ffi.
