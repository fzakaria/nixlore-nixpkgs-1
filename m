From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppp systemd integration
Date: Tue, 12 Dec 2023 19:16:13 +0000
Message-ID: <273756.c1852657231@nixpkgs.nixlore.dev>
In-Reply-To: <273756@nixpkgs.nixlore.dev>
References: <273756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273756#issuecomment-1852657231
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the amount of rebuilds this causes, this should probably go into the `staging` branch first.

I retargeted to staging

I am thoroughly surprised as to the amount of rebuilds – are we sure that's not spurious?
ppp ends up in NetworkManager but that wouldn't explain thousands of dependent packages, would it?
