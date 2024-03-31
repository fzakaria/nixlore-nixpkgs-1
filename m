From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Libsystem: remove broken `postFetch` step in `darling.src`
Date: Sun, 31 Mar 2024 15:02:57 +0000
Message-ID: <299969.c2028788878@nixpkgs.nixlore.dev>
In-Reply-To: <299969@nixpkgs.nixlore.dev>
References: <299969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299969#issuecomment-2028788878
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank thank you. Given the files inside `OpenDirectory`/`opendirectory` aren't used currently, I think your suggestion to just remove these two directories is the way to go since it avoids the potential issue with a hash mismatch depending on the case sensitivity of the filesystem. It's possible this isn't an issue at all, but I don't want to spend time investigating it when the files inside these two directories aren't needed anyway.

I will force push a commit to this PR branch which uses this approach with commit message explaining the reasoning.
