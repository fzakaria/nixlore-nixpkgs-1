From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk.frameworks.CoreFoundation: drop hook
Date: Mon, 29 Jan 2024 07:09:47 +0000
Message-ID: <284629.c1914086942@nixpkgs.nixlore.dev>
In-Reply-To: <284629@nixpkgs.nixlore.dev>
References: <284629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284629#issuecomment-1914086942
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be less risky. If you want to retarget your PR to staging-23.11, I can drop the backport label from this one.

Alright, see #284706. I had to open a new PR because changing the base without updating the branch first caused GitHub to automatically mass-assign code reviewers.
