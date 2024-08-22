From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade ansible and ansible-core
Date: Thu, 22 Aug 2024 15:17:15 +0000
Message-ID: <324076.c2304965334@nixpkgs.nixlore.dev>
In-Reply-To: <324076@nixpkgs.nixlore.dev>
References: <324076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324076#issuecomment-2304965334
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, upgraded. Failures actually not from this PR. Tested latest unstable. Merging after CI.

ansible-later: already broken
ansible-navigator: test failure, already broken before
kargo: already broken
ansible-runner: test failure, already broken before
ansible-kernel: depends on ansible-runner, broken
