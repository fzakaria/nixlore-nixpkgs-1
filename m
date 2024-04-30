From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard service is automatically disabled (start script broken)
Date: Tue, 30 Apr 2024 07:31:14 +0000
Message-ID: <306596.c2084590630@nixpkgs.nixlore.dev>
In-Reply-To: <306596@nixpkgs.nixlore.dev>
References: <306596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306596#issuecomment-2084590630
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very sorry. This was my own fault.
I didn't know the default-value syntax for bash variables, so this code confused me.
In the end it was a listen port collision.
