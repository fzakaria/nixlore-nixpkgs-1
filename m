From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: configure PYTHONMALLOC when using jemalloc
Date: Mon, 30 Dec 2024 16:49:59 +0000
Message-ID: <369444.c2565708541@nixpkgs.nixlore.dev>
In-Reply-To: <369444@nixpkgs.nixlore.dev>
References: <369444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369444#issuecomment-2565708541
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also still think we should enable jemalloc usage by default. The official docker image has been doing it for years.

I'm using for quite a while as well. If it's the upstream default anyways, I'd say go for it :)
