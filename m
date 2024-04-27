From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `buildkite-agent` doesn't support plugins
Date: Sat, 27 Apr 2024 09:32:00 +0000
Message-ID: <305065.c2080430887@nixpkgs.nixlore.dev>
In-Reply-To: <305065@nixpkgs.nixlore.dev>
References: <305065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305065#issuecomment-2080430887
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion is to have upstream not use `/bin/bash` - this is generally not portable.
