From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: fix withPackages invocation
Date: Tue, 03 Sep 2024 14:06:42 +0000
Message-ID: <331660.c2326620815@nixpkgs.nixlore.dev>
In-Reply-To: <331660@nixpkgs.nixlore.dev>
References: <331660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331660#issuecomment-2326620815
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was submitting my own PR when I noticed this one. I dunno about the PATH thing but since there is no answer on https://github.com/NixOS/nixpkgs/pull/325527#discussion_r1701063620 I think it's fine to merge.

I haven't tried yet but at some point we might want to do something like this as well to bypass pulumi's unbased warnings https://github.com/pulumi/pulumi/issues/14525#issuecomment-2322723229.
