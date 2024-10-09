From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Export environment variables required for GTK apps in dev shells
Date: Wed, 09 Oct 2024 20:12:53 +0000
Message-ID: <294411.c2403346016@nixpkgs.nixlore.dev>
In-Reply-To: <294411@nixpkgs.nixlore.dev>
References: <294411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294411#issuecomment-2403346016
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of the amount of rebuilds, you should probably rebase and target this PR on the staging branch.

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging

just make sure to mark this PR as a draft before pushing your rebased changes.
