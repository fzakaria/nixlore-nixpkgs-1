From: "tschai-yim" <tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obsidian: fix wayland support
Date: Thu, 22 Feb 2024 07:39:10 +0000
Message-ID: <284971.c1958866740@nixpkgs.nixlore.dev>
In-Reply-To: <284971@nixpkgs.nixlore.dev>
References: <284971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284971#issuecomment-1958866740
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we merge this PR? All users that reported a problem either used the wrong version or are not providing further details to see if it's actually an issue with this PR. For niknetniko and me, this patch works and was already proven to work in other chromium apps. 

It was still logging some errors for me when starting obsidian but rebasing to the newest `master` state fixed all these issues.
