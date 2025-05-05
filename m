From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: arm64 and Darwin ZHF fixes
Date: Mon, 05 May 2025 09:43:01 +0000
Message-ID: <404240.c2850462894@nixpkgs.nixlore.dev>
In-Reply-To: <404240@nixpkgs.nixlore.dev>
References: <404240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404240#issuecomment-2850462894
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin SDK path was fixed in the recent staging-next merge. Some more warnings were cleaned up too, because we just depend on a specific version of the SDK now. Simplified the Darwin-related changes a little, though we still enable tests because they now work.
