From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isd: init at 0.2.0
Date: Sun, 26 Jan 2025 10:40:37 +0000
Message-ID: <376933.c2614319563@nixpkgs.nixlore.dev>
In-Reply-To: <376933@nixpkgs.nixlore.dev>
References: <376933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376933#issuecomment-2614319563
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure on `aarch64-linux` appears to be caused by `python3Packages.tree-sitter` (and thus `python3Packages.textual`) failing to build ([see log](https://github.com/eljamm/nixpkgs-reviewing-workspace/actions/runs/12973778115/job/36182859144#step:7:564)).
