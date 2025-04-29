From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3lock{,-color}: fails to unlock with pam_warn
Date: Tue, 29 Apr 2025 14:38:18 +0000
Message-ID: <401891.c2839181530@nixpkgs.nixlore.dev>
In-Reply-To: <401891@nixpkgs.nixlore.dev>
References: <401891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401891#issuecomment-2839181530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow, this is a serious breaking change. Do you really think that cleaning up the pam module a bit is worth the risk of locking people out of their system? I would revert this immediately.

Is it a security issue to have those pam rules deployed by default on every machine if they are completely unused?
