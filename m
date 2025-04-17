From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: add rsync to wrapper
Date: Thu, 17 Apr 2025 07:39:11 +0000
Message-ID: <399084.c2812063014@nixpkgs.nixlore.dev>
In-Reply-To: <399084@nixpkgs.nixlore.dev>
References: <399084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399084#issuecomment-2812063014
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a specific rule for what commands should be added to the wrapper?

I don't think that there is a specific rule. Maybe we can add `gitMinimal` to the closure.
