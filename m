From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.0.0-beta.4 -> 1.0.0
Date: Thu, 12 Dec 2024 20:06:09 +0000
Message-ID: <363649.c2539911633@nixpkgs.nixlore.dev>
In-Reply-To: <363649@nixpkgs.nixlore.dev>
References: <363649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363649#issuecomment-2539911633
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This failed to build on my `aarch64-linux` machine because it seems to be looking for a gpg library:

Interesting, I did not think at all about `dev-dependencies` interfering with tests. As I initially said, all the heavy work is done lib side so better to just skip the check phase. Thank you for pointing it out, I'll push a fix.
