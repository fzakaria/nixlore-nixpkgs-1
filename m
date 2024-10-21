From: "abhisheksingh0x558" <abhisheksingh0x558@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fnlfmt: 0.3.1 -> 0.3.2
Date: Mon, 21 Oct 2024 06:48:00 +0000
Message-ID: <349207.c2425737076@nixpkgs.nixlore.dev>
In-Reply-To: <349207@nixpkgs.nixlore.dev>
References: <349207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349207#issuecomment-2425737076
X-GitHub-Login: abhisheksingh0x558
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage @khaneliman  I think this [commit](https://github.com/NixOS/nixpkgs/pull/349207/commits/07bdd84f7ecf7caded58d21cd4ac040b8abd48d1) should fix it. The issue was due this [change in rev](https://github.com/NixOS/nixpkgs/pull/349207/files#diff-dcb108f2dc451eb63b750e5f29419f2b9770cca9b81f61e81457d42f24234bf7R10)

I am pretty new to nix so I just added `tags/${version}/` to `cli.fnl` file path as prefix. Is there a better way to refer to tags in the `buildPhase` string?
