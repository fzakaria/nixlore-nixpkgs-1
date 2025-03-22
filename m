From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] mastodon: 4.3.4 -> 4.3.6
Date: Sat, 22 Mar 2025 11:12:42 +0000
Message-ID: <389693.c2745215630@nixpkgs.nixlore.dev>
In-Reply-To: <389693@nixpkgs.nixlore.dev>
References: <389693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389693#issuecomment-2745215630
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading the Bundler version seems to do the job, the tests are passing.
