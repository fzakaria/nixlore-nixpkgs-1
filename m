From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sat, 02 Mar 2024 08:31:13 +0000
Message-ID: <290979.c1974708842@nixpkgs.nixlore.dev>
In-Reply-To: <290979@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-1974708842
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I'm not thinking clearly today and I'm not very responsive this week. What do you think about the above points?

Let me experiment a little with different options. I am also not completely sold on any of them. The `mounts` option might seem very powerful because we get out of the equation to the user, however I do wonder if that is the best abstraction.
