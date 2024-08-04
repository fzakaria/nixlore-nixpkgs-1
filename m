From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20240422 -> 20240728
Date: Sun, 04 Aug 2024 17:55:58 +0000
Message-ID: <332084.c2267620381@nixpkgs.nixlore.dev>
In-Reply-To: <332084@nixpkgs.nixlore.dev>
References: <332084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332084#issuecomment-2267620381
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bison` seems to be needed as `nativeBuildInput` as the package fails with `bison: command not found` otherwise. Any idea what else might be going wrong, @AndersonTorres?
