From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: actually run go tests
Date: Mon, 17 Jun 2024 15:57:40 +0000
Message-ID: <320085.c2173782801@nixpkgs.nixlore.dev>
In-Reply-To: <320085@nixpkgs.nixlore.dev>
References: <320085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320085#issuecomment-2173782801
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chatted a bit with @adamcstephens in private, found the root cause and wrote a patch.

There is now https://codeberg.org/forgejo/forgejo/pulls/4161 to fix this upstream.
