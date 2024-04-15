From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 15 Apr 2024 15:19:57 +0000
Message-ID: <303286.c2057117162@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2057117162
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @RaitoBezarius , I think some time on nixpkgs unstable is warranted to ensure that there's no obvious regressions. (e.g. submodule flake usage broke in 2.20).

EDIT:
I'll defer the judgement call to @wegank. But the nix cli default is definitely something I would like to be more cautious about updating, as it directly relates to the usability of nix at large.

EDIT (@wegank):
NixOS 24.05 will ship Nix 2.18.
