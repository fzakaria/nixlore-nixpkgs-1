From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Fri, 06 Jun 2025 03:36:02 +0000
Message-ID: <407768.c2947974464@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-2947974464
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, I'm shutting up now.

Apologies if I came across as pushy or "I'm right you're wrong", that wasn't my intention - I'm just trying to reason through it as the benefits and downsides didn't line up for me. Sorry!

> You'll find this kind of set up with various different services in nixpkgs.

AFAICT it's only prowlarr that does this, feel free to correct me if I'm wrong. I'm beginning to think that nixpkgs needs a formal RFC for how users/groups, ownership of files, and hardening options of services work, since implementations seem to vary quite a bit - some have `tmpfiles` rules conditional on the user/group remaining default, some do it unconditionally, some (few?) don't manage ownership at all, etc. etc. It would be nice to have a standard to go by as to how to decide and how to implement things - what to manage in the module and what to leave to the users' discretion.
