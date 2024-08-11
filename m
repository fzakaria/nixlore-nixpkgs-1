From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 16:00:27 +0000
Message-ID: <324127.c2282805111@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2282805111
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I tested if I really managed to fix the raw/heif issues and yes indeed :tada: 
> [Here](https://cloud.frogeye.fr/s/MJBD5tFmt8JCy77) are some samples that work on a Docker setup if you want to test for yourself.

Thanks, for having a look at the issue, vips is built with `-Dtiff=disable` now.
