From: "cortsf" <cortsf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inv-sig-helper: 0-unstable-2025-03-27 -> 0-unstable-2025-04-03
Date: Thu, 03 Apr 2025 22:42:06 +0000
Message-ID: <395818.c2777152308@nixpkgs.nixlore.dev>
In-Reply-To: <395818@nixpkgs.nixlore.dev>
References: <395818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395818#issuecomment-2777152308
X-GitHub-Login: cortsf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. However the script should not be interactive. It should also be set in `passthru.updateScript`. By the way, why wouldn't `nix-update-script` do the job here?

Didn't knew about `passthru.updateScript` 🤣. `passthru.updateScript = unstableGitUpdater { };` does the job, there is no need for a new script.
