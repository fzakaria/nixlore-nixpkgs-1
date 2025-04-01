From: "kernelwernel" <kernelwernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.4.1
Date: Tue, 01 Apr 2025 20:08:53 +0000
Message-ID: <390431.c2770566482@nixpkgs.nixlore.dev>
In-Reply-To: <390431@nixpkgs.nixlore.dev>
References: <390431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390431#issuecomment-2770566482
X-GitHub-Login: kernelwernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kernelwernel I've updated to 2.1.1, thanks! However with this release the version check fails; the program reports version 2.1 when run with the `--version` flag. I've removed the version check for now, but it would be nice if it was reported correctly.

I’ll check why that’s happening but it should be an easy fix.

Unfortunately I’m in a different country for a university trip at the moment, and I can’t access the hotel wifi from my laptop for the past few days no matter what I do. I should be back in 2 or 3 days though, sorry.


> @ners this is still failing to build for `x86_64-darwin`. can you mark it as unsupported for that platform (works for `aarch64-darwin`)? alternatively, maybe @kernelwernel has input RE supporting that platform.

Strange, is it possible if I can have the error message(s)?
