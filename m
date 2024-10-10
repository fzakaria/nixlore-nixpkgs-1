From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Thu, 10 Oct 2024 21:12:05 +0000
Message-ID: <340054.r2361430167@nixpkgs.nixlore.dev>
In-Reply-To: <340054@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#pullrequestreview-2361430167
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to add an assertion that `server_url` doesn't end in `base_domain`.
I had to roll back to a previous configuration because headscale didn't start anymore, hard to do without the VPN connection to the server. Such an assertion would have saved me.
