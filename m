From: "Nishimara" <Nishimara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: init
Date: Fri, 11 Oct 2024 10:54:45 +0000
Message-ID: <347805.c2407157744@nixpkgs.nixlore.dev>
In-Reply-To: <347805@nixpkgs.nixlore.dev>
References: <347805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347805#issuecomment-2407157744
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case, I don't see much advantage of your solution over https://github.com/aca/zapret-flake.nix or nishimara's solution.

If you decide to keep this flake in inputs after merge, you need to disable zapret in nixpkgs
```nix
disabledModules = [
  "services/networking/zapret.nix"
];
```
