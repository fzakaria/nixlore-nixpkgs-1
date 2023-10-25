From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: stateless configuration
Date: Wed, 25 Oct 2023 23:44:13 +0000
Message-ID: <262767.c1780205106@nixpkgs.nixlore.dev>
In-Reply-To: <262767@nixpkgs.nixlore.dev>
References: <262767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262767#issuecomment-1780205106
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to remove all the files except `rt_tables`.

> You should be able to just disable the option for now.

It's enabled indirectly by a VPN that I use. Feel free to close the PR if you think a more appropriate solution is in-order.
