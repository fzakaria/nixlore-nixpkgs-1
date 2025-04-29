From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] canaille: 0.0.57 -> 0.0.74
Date: Tue, 29 Apr 2025 13:08:49 +0000
Message-ID: <402797.c2838821394@nixpkgs.nixlore.dev>
In-Reply-To: <402797@nixpkgs.nixlore.dev>
References: <402797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402797#issuecomment-2838821394
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli Yeah I was wondering wether it might be worth it to merge authlib and just fix forward from there? From first glance it looks like quite the effort to fix everything before merging.

No, this means breaking a lot of things, while we're somewhat close to the branchoff. The fixes should cook here in this PR.
