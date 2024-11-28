From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts: handle nested attrsets
Date: Thu, 28 Nov 2024 12:34:59 +0000
Message-ID: <359625.c2506019074@nixpkgs.nixlore.dev>
In-Reply-To: <359625@nixpkgs.nixlore.dev>
References: <359625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359625#issuecomment-2506019074
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tangential to this PR: mpv scripts could benefit from switching over to the same `lib.filesystem.packagesFromDirectoryRecursive` infrastructure used by `pkgs/by-name`.

Agreed!  I had written a draft of something equivalent, back before `by-name` was a thing, but it seemed like the complexity-to-ergonomics ratio wasn't that favorable at the time.

Of course, this is completely different now there is a `lib` function we can reuse.
