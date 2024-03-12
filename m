From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawterm: unstable-2024-02-18 -> unstable-2024-03-11
Date: Tue, 12 Mar 2024 15:07:37 +0000
Message-ID: <295244.c1991874468@nixpkgs.nixlore.dev>
In-Reply-To: <295244@nixpkgs.nixlore.dev>
References: <295244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295244#issuecomment-1991874468
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wayland test failure here is indeed a problem with the upstream code, unsure if the recent refactoring caused this issue or if updates/changes in cage are causing it. Either way things need to be fixed so the current commit that this PR is using is not going to be suitable. Closing this while I debug why this is the issue upstream.
