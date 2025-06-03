From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: change `cfg.database.createDatabase` default from `true` to `false`
Date: Tue, 03 Jun 2025 16:39:37 +0000
Message-ID: <413498.r2893307986@nixpkgs.nixlore.dev>
In-Reply-To: <413498@nixpkgs.nixlore.dev>
References: <413498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413498#pullrequestreview-2893307986
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We can't change the default like this. If we want to move forward with a different default, we'll have to use `system.stateVersion` to only apply it moving forward, and not cause breakage for existing users using the existing default.
