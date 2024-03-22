From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: improve manage script
Date: Fri, 22 Mar 2024 21:03:45 +0000
Message-ID: <298168.c2015911771@nixpkgs.nixlore.dev>
In-Reply-To: <298168@nixpkgs.nixlore.dev>
References: <298168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298168#issuecomment-2015911771
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't set `--wdns`, not sure what that provides in Photoprism's case, if you could chime in @Pablo1107?

The `--wdns` argument sets the working directory. I don't think it's necessary in all cases, but it's best to have in there in case the binary expects to be ran in the service folder.

I didn't tested the PR but lgtm.
