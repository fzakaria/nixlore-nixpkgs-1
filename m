From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 11.0.0 -> 11.0.1
Date: Fri, 02 May 2025 18:05:39 +0000
Message-ID: <403689.r2812616274@nixpkgs.nixlore.dev>
In-Reply-To: <403689@nixpkgs.nixlore.dev>
References: <403689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403689#pullrequestreview-2812616274
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff itself looks good, but the commit title should drop the leading `v` in front of the versions, like I did with the PR title.

you can either opt to amend and force-push your commit yourself, or we (committers) can modify the commit message by using a squash merge instead of a regular merge.
up to you, whatever you prefer.
