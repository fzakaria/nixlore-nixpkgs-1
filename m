From: "iamtimmy" <iamtimmy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oversteer: fix udev rule package paths
Date: Fri, 13 Dec 2024 19:54:02 +0000
Message-ID: <364728.c2542191619@nixpkgs.nixlore.dev>
In-Reply-To: <364728@nixpkgs.nixlore.dev>
References: <364728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364728#issuecomment-2542191619
X-GitHub-Login: iamtimmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why `--replace-warn` instead of `--replace-fail`?

Because of the other udev rules detailed above (Gosh you're fast). Should I add --replace-fail to the /bin/sh substitution? That one does work.
