From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Sun, 10 Aug 2025 10:51:16 +0000
Message-ID: <411958.c3172542218@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3172542218
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup in https://github.com/NixOS/nixpkgs/pull/432495

> although the answer will probably be won't fix, it might make sense to file a bug against CppNix/Lix for this.

Upon revisiting this, I do think it's perfectly fine to hide all of sysfs to not allow builds to somehow depend on hardware details, that's something Nix wants to avoid. While this was a bit hairy, I think it's actually OK to let the maintainers handle the situation, i.e. by disabling the test in question.
