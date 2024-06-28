From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dictd: treat SIGTERM exit status as success
Date: Fri, 28 Jun 2024 22:22:23 +0000
Message-ID: <323020.c2197728015@nixpkgs.nixlore.dev>
In-Reply-To: <323020@nixpkgs.nixlore.dev>
References: <323020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323020#issuecomment-2197728015
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an upstream issue about exiting cleanly upon receiving SIGTERM: https://github.com/cheusov/dictd/issues/22
