From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-container-registry: disable flaky test
Date: Mon, 17 Mar 2025 10:27:18 +0000
Message-ID: <390626.r2689939668@nixpkgs.nixlore.dev>
In-Reply-To: <390626@nixpkgs.nixlore.dev>
References: <390626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390626#pullrequestreview-2689939668
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm currently running `nixpkgs-review` and going to merge this after it passes.

IMO `skippedTests` should be an abstraction provided by `buildGoModule`, but this is totally out of scope here.

Reviewed-by: xanderio <xanderio@users.noreply.github.com>
