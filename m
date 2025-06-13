From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lolcat: `Source locally installed gems is ignoring because it is missing extensions`
Date: Fri, 13 Jun 2025 03:29:46 +0000
Message-ID: <400243.c2968910895@nixpkgs.nixlore.dev>
In-Reply-To: <400243@nixpkgs.nixlore.dev>
References: <400243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400243#issuecomment-2968910895
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[pr](https://github.com/NixOS/nixpkgs/pull/415278#event-18123802482) has not resolved the problem:
```console
> nix run github:NixOS/nixpkgs/f9bfc1332b6a0c16f335efa96804c4942c28cf9d#lolcat -- <<< "help me" 
Source locally installed gems is ignoring #<Bundler::StubSpecification name=rbs version=3.4.0 platform=ruby> because it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=racc version=1.7.3 platform=ruby> because it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=debug version=1.9.2 platform=ruby> because it is missing extensions
help me
```
