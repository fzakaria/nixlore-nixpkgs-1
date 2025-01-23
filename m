From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: Expose checkValidity and add to all-packages
Date: Thu, 23 Jan 2025 21:13:34 +0000
Message-ID: <339597.c2611029644@nixpkgs.nixlore.dev>
In-Reply-To: <339597@nixpkgs.nixlore.dev>
References: <339597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339597#issuecomment-2611029644
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best solution would be to use GitHub merge queues to ensure that each PR gets eval tested on its actual merged parent before landing. Multiple PRs in the queue at once can have their evaluation tested in parallel to not slow down merging too much.
