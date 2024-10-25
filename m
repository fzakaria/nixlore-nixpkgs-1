From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen: 0.17.1 -> 0.17.6
Date: Fri, 25 Oct 2024 14:16:25 +0000
Message-ID: <349290.c2437937837@nixpkgs.nixlore.dev>
In-Reply-To: <349290@nixpkgs.nixlore.dev>
References: <349290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349290#issuecomment-2437937837
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 0.18.0

Thanks for the notice!

If you want to submit a PR please update `mutagen-compose` and `mutagen` at the same time. They do not talk to each other unless they are the same version. I have no idea why someone had previously updated `mutagen-compose` to 0.17.6 without updating `mutagen` at the same time, as it makes `mutagen-compose` useless.
