From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "typescript: 5.8.2 -> 5.8.3"
Date: Thu, 05 Jun 2025 19:03:16 +0000
Message-ID: <414309.r2901779575@nixpkgs.nixlore.dev>
In-Reply-To: <414309@nixpkgs.nixlore.dev>
References: <414309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414309#pullrequestreview-2901779575
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Blocking.

Vendoring lockfiles is undesired and discouraged, but not "unacceptable" in scenarios where upstream lockfile is missing/not up-do date/simply incorrect.

I do not think reverting is a good idea. Lockfile will likely be removed in the next bump if upstream fixes it.
