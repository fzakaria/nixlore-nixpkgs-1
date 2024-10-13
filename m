From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: fix reference to build platform coreutils
Date: Sun, 13 Oct 2024 07:55:20 +0000
Message-ID: <348156.c2408870396@nixpkgs.nixlore.dev>
In-Reply-To: <348156@nixpkgs.nixlore.dev>
References: <348156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348156#issuecomment-2408870396
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but do you know what’s up with it installing non‐executable files with a `#!/bin/false` shebang in the first place?
