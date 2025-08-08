From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-ui-server: init at 2.43.2
Date: Fri, 08 Aug 2025 17:56:21 +0000
Message-ID: <411164.c3168868924@nixpkgs.nixlore.dev>
In-Reply-To: <411164@nixpkgs.nixlore.dev>
References: <411164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411164#issuecomment-3168868924
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, now that I've come across https://learn.temporal.io/tutorials/infrastructure/ - I realize that the Go code in `ui-server` is separate Go code from what's in `temporal` directly.
> 
> I don't have have commit privs here, but I am working on a service + integration test for Temporal itself which is at [master...jpds:nixpkgs:temporal-module](https://github.com/NixOS/nixpkgs/compare/master...jpds:nixpkgs:temporal-module) (which be ready for a PR soonish)

Thanks for sharing this! Do you plan to add the UI part to it as well?
