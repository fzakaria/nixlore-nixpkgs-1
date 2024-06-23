From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: handle case where ZBOOT EFI stub is the target
Date: Sun, 23 Jun 2024 12:46:18 +0000
Message-ID: <277975.c2184975737@nixpkgs.nixlore.dev>
In-Reply-To: <277975@nixpkgs.nixlore.dev>
References: <277975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277975#issuecomment-2184975737
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 sorry the history looks kinda weird! I accidentally rebased this PR on master, when it was targeted at staging, so it pulled in a few unrelated files which then pulled in the maintainers for those files. IIRC, the only original reviewer that got pulled in was amjoseph.
