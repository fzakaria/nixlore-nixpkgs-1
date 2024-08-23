From: "jonas-w" <jonas-w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: scale
Date: Fri, 23 Aug 2024 14:21:59 +0000
Message-ID: <327469.c2307200078@nixpkgs.nixlore.dev>
In-Reply-To: <327469@nixpkgs.nixlore.dev>
References: <327469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327469#issuecomment-2307200078
X-GitHub-Login: jonas-w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@errnoh oh wow, sorry I completely forgot about this!

@mksafavi should not recompile anything as it isn't used in any other package, but you could probably use it as a drop-in in other packages
