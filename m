From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstatus: add `grep` to `nativeBuildInputs` for `darwin`
Date: Mon, 25 Nov 2024 21:55:36 +0000
Message-ID: <359036.c2499116241@nixpkgs.nixlore.dev>
In-Reply-To: <359036@nixpkgs.nixlore.dev>
References: <359036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359036#issuecomment-2499116241
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good. Cached poisoned build sounds like thee real issue here. Looks like any derivation change would magically fix the build.
