From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/github-runners: remove single runner module, rework default name, add `noDefaultLabels`
Date: Sun, 04 Feb 2024 17:16:43 +0000
Message-ID: <284814.r1861504349@nixpkgs.nixlore.dev>
In-Reply-To: <284814@nixpkgs.nixlore.dev>
References: <284814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284814#pullrequestreview-1861504349
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes look good to me. I also checked
* that using the removed option points to using `services.github-runners.*`
* that the default `name` and `name = null` work
* setting `noDefaultLabels = true` requires `extraLabels` to be set

Reviewed-by: Trundle <Trundle@users.noreply.github.com>
