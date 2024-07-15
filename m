From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runNixOSTest fails with sharedDirectories
Date: Mon, 15 Jul 2024 05:32:49 +0000
Message-ID: <322228.c2227728289@nixpkgs.nixlore.dev>
In-Reply-To: <322228@nixpkgs.nixlore.dev>
References: <322228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322228#issuecomment-2227728289
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once I remove the share, the build passes. The directory exists, so I guess this has to do with the build sandboxing?

Interestingly, the failure still occurs even when building with `--no-sandbox`. The interactive driver run manually has no such issue, though.
