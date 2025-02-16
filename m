From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poco: 1.13.3 -> 1.14.1
Date: Sun, 16 Feb 2025 17:12:01 +0000
Message-ID: <369312.c2661529925@nixpkgs.nixlore.dev>
In-Reply-To: <369312@nixpkgs.nixlore.dev>
References: <369312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369312#issuecomment-2661529925
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pulled the PR and slightly reworded the comment

Sorry, I did push some additional commits that also fixed the comments. For example, the patch actually disables the internal  pcre artifacts for _static_ builds, not all the time. :/ Not quite sure what happened, but those didn't seem to become part of the pull request. I'll create a new one for that.

See https://github.com/trofi/nixpkgs/pull/4
