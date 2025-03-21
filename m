From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport of #389509 to release 24.11
Date: Fri, 21 Mar 2025 23:09:51 +0000
Message-ID: <389756.c2744655005@nixpkgs.nixlore.dev>
In-Reply-To: <389756@nixpkgs.nixlore.dev>
References: <389756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389756#issuecomment-2744655005
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tbh, all that this PR does is update plugin versions, hence requiring a newer version of the IDE.

Meaning that this PR is not really to be back-ported to 24.11 either way, really. I agree that the process of updating plugins or add new plugins probably needs improvements, but as such it's blocking anyone with IntelliJ and plugins on 24.11 to be stuck in limbo and unable to update nixpkgs at all since this has been merged. I'd definitely appreciate if we could roll this back until we come up with a proper solution.
