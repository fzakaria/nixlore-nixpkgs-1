From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add usrBinEnv setup hook for running scripts with `#!/usr/bin/env` shebang during build without patching them
Date: Wed, 07 Aug 2024 19:34:04 +0000
Message-ID: <319420.r2226029231@nixpkgs.nixlore.dev>
In-Reply-To: <319420@nixpkgs.nixlore.dev>
References: <319420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319420#pullrequestreview-2226029231
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`mkdir -m 0755 -p /usr/bin` fails here:
> mkdir: cannot create directory '/usr': Permission denied

If this actually works on your system, please add a test demonstrating that.
