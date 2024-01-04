From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canonicalize-jar: fix and refactor
Date: Thu, 04 Jan 2024 20:15:29 +0000
Message-ID: <278322.c1877704143@nixpkgs.nixlore.dev>
In-Reply-To: <278322@nixpkgs.nixlore.dev>
References: <278322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278322#issuecomment-1877704143
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be a nuclear option, but we could apply [this patch](https://src.fedoraproject.org/rpms/unzip/raw/rawhide/f/unzip-zipbomb-switch.patch) to `unzip`. Fedora does it, and I'm pretty sure some other distros do too.

Yeah, I also saw this mentioned somewhere, thanks for mentioning it here too

I guess this patch does not change anything about how unzip originally works, so I think this could be a possible acceptable solution
