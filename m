From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Psmisc fall back to stat, when statx is missing
Date: Tue, 12 Dec 2023 19:45:04 +0000
Message-ID: <273747.c1852696897@nixpkgs.nixlore.dev>
In-Reply-To: <273747@nixpkgs.nixlore.dev>
References: <273747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273747#issuecomment-1852696897
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this pr does not fix the issue everywhere, it seems in some places statx returns (via errno) EINVAL, when kernel return ENOSYS I'll investigate this more.
