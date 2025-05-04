From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter: unbreak on gcc 14, modernize
Date: Sun, 04 May 2025 20:18:25 +0000
Message-ID: <396975.c2849400312@nixpkgs.nixlore.dev>
In-Reply-To: <396975@nixpkgs.nixlore.dev>
References: <396975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396975#issuecomment-2849400312
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather avoid patching this software: it's been unchanged since 1995. Setting `-std=c89` fixes the build.
