From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: add giflib build dependency
Date: Sun, 17 Mar 2024 20:42:39 +0000
Message-ID: <296681.c2002611135@nixpkgs.nixlore.dev>
In-Reply-To: <296681@nixpkgs.nixlore.dev>
References: <296681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296681#issuecomment-2002611135
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah... I have giflib installed via Homebrew (which I'm in the process of migrating away from), so it finds that in /usr/lib.

Oh, so that's why it builds ok for me on my machine. This is starting to make sense finally; config determines you do have `giflib`, build fails to find headers for it.

Does it build if you use `sandbox = true` then?
