From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: inherit {base,extra}Modules
Date: Fri, 18 Oct 2024 15:11:23 +0000
Message-ID: <349163.c2422700075@nixpkgs.nixlore.dev>
In-Reply-To: <349163@nixpkgs.nixlore.dev>
References: <349163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349163#issuecomment-2422700075
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a PR to eventually remove the environment variable, but the use case "pretend NixOS has an extra/different module" also comes up in the test framework (implemented with `baseModules` instead), so I'm leaning toward documenting it for that purpose.
- https://github.com/NixOS/nixpkgs/pull/349549#issuecomment-2422693053
