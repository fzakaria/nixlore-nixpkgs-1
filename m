From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishu: fix broken symlink to libcurl.so
Date: Sun, 09 Feb 2025 16:53:13 +0000
Message-ID: <380267.c2646402393@nixpkgs.nixlore.dev>
In-Reply-To: <380267@nixpkgs.nixlore.dev>
References: <380267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380267#issuecomment-2646402393
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update: I found that the latest `feishu` package (7.32.11) no longer contains `libcurl.so`, I think we can just delete the line that creates the symlink

Did you maybe even find a commit upstream where it was removed? That would make it crystal-clear.

But yeah, this sounds reasonable.
