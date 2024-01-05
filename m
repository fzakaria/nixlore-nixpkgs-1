From: "lpchaim" <lpchaim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traefik: also substitute environment variables in dynamic config file
Date: Fri, 05 Jan 2024 21:00:27 +0000
Message-ID: <278965.c1879251164@nixpkgs.nixlore.dev>
In-Reply-To: <278965@nixpkgs.nixlore.dev>
References: <278965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278965#issuecomment-1879251164
X-GitHub-Login: lpchaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this is necessary, traefik already supports go templating: https://doc.traefik.io/traefik/providers/file/#go-templating

You're right, I'd somehow managed to completely miss that Traefik feature so far 😅
I'll go ahead and close this
