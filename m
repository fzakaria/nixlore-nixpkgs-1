From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `alsa-ucm-conf` refers to `/bin/rm` and `/bin/mkdir`
Date: Fri, 08 Mar 2024 15:55:34 +0000
Message-ID: <294170.c1985944340@nixpkgs.nixlore.dev>
In-Reply-To: <294170@nixpkgs.nixlore.dev>
References: <294170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294170#issuecomment-1985944340
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the error. Seems this is coming from [`alsa-ucm-conf`](https://github.com/alsa-project/alsa-ucm-conf/blob/master/ucm2/lib/card-init.conf#L8-L9), and is present in the nixpkgs package as well.
