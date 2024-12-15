From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libuv: disable flaky darwin test and enable some tests on x64 darwin
Date: Sun, 15 Dec 2024 23:46:02 +0000
Message-ID: <364055.c2544194697@nixpkgs.nixlore.dev>
In-Reply-To: <364055@nixpkgs.nixlore.dev>
References: <364055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364055#issuecomment-2544194697
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be better to backport the patch — it'll be noticed when updating, whereas a manually disabled test is unlikely to be.

it will prevent the auto-updater from updating the package as the patch will conflict

[edit] tho could conditionally disable with `versionOlder`
