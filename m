From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos-option: cleanup and linting
Date: Mon, 18 Nov 2024 22:25:26 +0000
Message-ID: <355748.c2484261982@nixpkgs.nixlore.dev>
In-Reply-To: <355748@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748#issuecomment-2484261982
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am opposed since I want nixos-option gone as a going concern, rather than increased in complexity/maintenance-level.
 
Looks like the other pull request is still not finished as well. What's you ETA on that?
It should be also easier to support flakes with this approach btw. No need to fiddle with `builtins.getFlake`.
