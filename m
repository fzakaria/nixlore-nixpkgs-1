From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Mon, 12 Aug 2024 22:03:58 +0000
Message-ID: <332183.c2284980734@nixpkgs.nixlore.dev>
In-Reply-To: <332183@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#issuecomment-2284980734
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How often do your nodes change from being able to run kata containers to not being able to?

Probably not often, but I'd like the workflow of creating a cluster and then later enabling Kata Containers to work. Thanks for the `service.k3s.manifests` suggestion, I'll have to think about that.

I think this PR is ready to go?
