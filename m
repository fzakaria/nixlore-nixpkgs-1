From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 16.11.5 -> 17.1.1
Date: Tue, 28 May 2024 11:06:27 +0000
Message-ID: <313984.c2134945980@nixpkgs.nixlore.dev>
In-Reply-To: <313984@nixpkgs.nixlore.dev>
References: <313984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313984#issuecomment-2134945980
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. This "breaks" gitlab-runners, registered through the nixos module.

https://docs.gitlab.com/17.0/ee/ci/runners/new_creation_workflow.html#using-registration-tokens-after-gitlab-170

So it seems like we'll finally need to get around to fixing https://github.com/NixOS/nixpkgs/issues/282238
