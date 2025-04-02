From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] substituteAll: deprecate
Date: Wed, 02 Apr 2025 17:26:37 +0000
Message-ID: <395275.c2773248607@nixpkgs.nixlore.dev>
In-Reply-To: <395275@nixpkgs.nixlore.dev>
References: <395275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395275#issuecomment-2773248607
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we immediately deprecate the bash function substituteAll as well? We have not replaced its usage throughout nixpkgs, yet, but even if we add bash/docs warnings now, eval would not fail, so we don't need to wait with deprecation until we're clean.

I don't have a strong opinion other than that going off half-cocked is a bad idea. We're tracking the removal of the Nix function / build helper in https://github.com/NixOS/nixpkgs/issues/237216, not the Bash function, as I read it. So let's keep the course and merge this.
