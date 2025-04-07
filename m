From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.4.3 -> 7.5.3 and use non-EOL dotnet
Date: Mon, 07 Apr 2025 07:31:07 +0000
Message-ID: <378332.c2782291915@nixpkgs.nixlore.dev>
In-Reply-To: <378332@nixpkgs.nixlore.dev>
References: <378332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378332#issuecomment-2782291915
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elfenermarcell Please resolve the merge conflicts, it was likely caused by formatting changes, https://github.com/NixOS/nixpkgs/issues/395247 should make it easier.

The eval check failed because of a GitHub bug, usually rerunning it (eg. by force-pushing) does the job. This could be a reason this PR wasn't merged yet.
