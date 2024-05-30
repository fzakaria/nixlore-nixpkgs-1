From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: update version flag to match upstream
Date: Thu, 30 May 2024 04:41:45 +0000
Message-ID: <315725.r2087213048@nixpkgs.nixlore.dev>
In-Reply-To: <315725@nixpkgs.nixlore.dev>
References: <315725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315725#pullrequestreview-2087213048
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.

It'd be great if you could add a `testers.testVersion` test to catch this going forward but while reviewing this, it appears that you can't run `--version` without a server running? That seems like an oversight.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
