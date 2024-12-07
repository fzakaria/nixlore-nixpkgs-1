From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add various has* flags useful for embedded systems
Date: Sat, 07 Dec 2024 17:22:12 +0000
Message-ID: <352629.r2486657175@nixpkgs.nixlore.dev>
In-Reply-To: <352629@nixpkgs.nixlore.dev>
References: <352629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352629#pullrequestreview-2486657175
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A lot of these are policy decisions rather than facts about platforms — "You often don't want…", "is probably a rare edge-case" etc.  I don't think that belongs in lib/systems — it would make more sense as a Nixpkgs config option maybe.  A default for that based on the system being built for would probably be fine.

The ones that are actual platform facts, like `hasSystemLibunwind` are fine.
