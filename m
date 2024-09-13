From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] Backport 339264 to release 24.05
Date: Fri, 13 Sep 2024 19:03:50 +0000
Message-ID: <340037.c2349944708@nixpkgs.nixlore.dev>
In-Reply-To: <340037@nixpkgs.nixlore.dev>
References: <340037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340037#issuecomment-2349944708
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cherry-pick check is failing: https://github.com/NixOS/nixpkgs/actions/runs/10736215337/job/29775134085?pr=340037

Thank you for the call-out, in this case it would be expected to fail as the PRs commits will not match exactly. We are not going to be migrating the `k3s` alias on stable to a newer revision as was done on unstable, but we still want the latest revision(s) to be available on stable (e.g. k3s_1_28, k3s_1_29, k3s_1_30, and k3s_1_31 packages)
