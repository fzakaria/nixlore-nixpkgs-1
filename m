From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sun, 01 Dec 2024 06:14:50 +0000
Message-ID: <350069.c2509592671@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2509592671
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this imported in my flake as an overlay so I have to seperately turn on cudaSupport for PassiveLemon's fork of nixpkgs. I don't know what you do, but maybe you also have to manually turn it on somewhere? Cause wivrn only shows nvenc greyed out when it isnt built with cudaSupport
