From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thanos: Added grpc-compression option
Date: Thu, 21 Mar 2024 19:30:52 +0000
Message-ID: <296759.c2013463864@nixpkgs.nixlore.dev>
In-Reply-To: <296759@nixpkgs.nixlore.dev>
References: <296759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296759#issuecomment-2013463864
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will take a look to the Thanos module soon to comply with [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2).

We should migrate to use structural settings instead (same for Prometheus module).
Or at least add some kind of `extraArgs` option, so that we can pass custom arguments to the `thanos` executable without having to add them into the NixOS module each time Thanos team adds new arguments.
