From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensordict: disable flaky test on aarch64-linux
Date: Sun, 09 Jun 2024 12:16:16 +0000
Message-ID: <318508.c2156508980@nixpkgs.nixlore.dev>
In-Reply-To: <318508@nixpkgs.nixlore.dev>
References: <318508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318508#issuecomment-2156508980
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, and my recommendation was to send a patch to replace the distutils usage seen in that stack trace.

https://github.com/NixOS/nixpkgs/pull/318508#issuecomment-2156494313 links to the original implementation of strtobool.
