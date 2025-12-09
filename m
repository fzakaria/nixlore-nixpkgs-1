From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emergency mode needs to provide network access
Date: Tue, 09 Dec 2025 22:28:19 +0000
Message-ID: <295773.c3634554954@nixpkgs.nixlore.dev>
In-Reply-To: <295773@nixpkgs.nixlore.dev>
References: <295773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295773#issuecomment-3634554954
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emergency mode is during stage-1, I think stage-2 pivot is after the mounts you describe? I observe that `boot.initrd.network.ssh` option, for example, has existed since before this issue has been open, so it might be the issue of documentation using different vocabulary than expected
