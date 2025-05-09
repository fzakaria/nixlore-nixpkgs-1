From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/healthchecks: migration fails due to pydantic schema
Date: Fri, 09 May 2025 13:51:07 +0000
Message-ID: <401010.c2866637157@nixpkgs.nixlore.dev>
In-Reply-To: <401010@nixpkgs.nixlore.dev>
References: <401010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401010#issuecomment-2866637157
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie I haven't thought deeper about the override debate here yet, but ideally ofc we would apply all necessary overrides to the package where possible.

Coming back to this issue: Upgrading pydantic is a bit of a chore as so many things depend on it. 

So I think it might stay broken at first and during the 25.05 ZHF campaign. After the release, we can add pydantic to a python-updates cycle and backport that. :/
