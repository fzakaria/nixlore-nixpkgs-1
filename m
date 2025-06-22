From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: listen to all ipv6 when enabled
Date: Sun, 22 Jun 2025 14:49:26 +0000
Message-ID: <418904.c2994257487@nixpkgs.nixlore.dev>
In-Reply-To: <418904@nixpkgs.nixlore.dev>
References: <418904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418904#issuecomment-2994257487
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it doesn't match any listen blocks, so

Regarding that observation. The docs state

> The default_server parameter, if present, will cause the server to become the default server for the specified address:port pair

which means that nothing should be matched (and probably there shouldn't be anything listening in the first place), right?

Can you give me a minimal reproducer of that, please?

I'd really like to understand what's going on first before fixing a bug that potentially doesn't even exist.
