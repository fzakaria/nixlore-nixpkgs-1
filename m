From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: interpolate src.rev into meta.changelog instead of version
Date: Thu, 28 Mar 2024 01:46:55 +0000
Message-ID: <299597.c2024252563@nixpkgs.nixlore.dev>
In-Reply-To: <299597@nixpkgs.nixlore.dev>
References: <299597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299597#issuecomment-2024252563
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, fair point, although i think it should be fine to just not use the fully-qualified ref name in that case? just do `rev = "v${version}"`?
