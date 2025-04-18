From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix versionCheckHook in nativeInstallCheck
Date: Fri, 18 Apr 2025 00:21:36 +0000
Message-ID: <399584.c2814245752@nixpkgs.nixlore.dev>
In-Reply-To: <399584@nixpkgs.nixlore.dev>
References: <399584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399584#issuecomment-2814245752
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ollama checkPhase is failing on darwin, seemingly unrelated to any changes made in this pr https://github.com/awwpotato/nixpkgs-review-gha/actions/runs/14526839656/job/40759863352#step:7:3150
> ollama> pc      0x19dbc8060
> ollama> fault   0x19dbc8060
> ollama> FAIL    github.com/ollama/ollama/discover       0.036s
> ollama> FAIL

EDIT: probably a darwin sandboxing issue
