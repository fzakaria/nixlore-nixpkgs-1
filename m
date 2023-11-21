From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Tue, 21 Nov 2023 17:53:35 +0000
Message-ID: <269005.r1742703601@nixpkgs.nixlore.dev>
In-Reply-To: <269005@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#pullrequestreview-1742703601
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

<strike>This has nothing to do with your packaging, but looking at the upstream source, the shell scripts make a quite poor impression. They claim to be `#!/bin/sh` but then use `function` which is Bash-only. I haven't run shellcheck yet...</strike>

Oops, on further inspection it turns out the snippet in question is an embedded AWK script.
