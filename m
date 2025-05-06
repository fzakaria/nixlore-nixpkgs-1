From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openshot-qt: fix runtime error
Date: Tue, 06 May 2025 11:12:26 +0000
Message-ID: <404562.r2817872054@nixpkgs.nixlore.dev>
In-Reply-To: <404562@nixpkgs.nixlore.dev>
References: <404562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404562#pullrequestreview-2817872054
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the fix!

I tested the binary on x86_64-linux, works well and rendered a video using it.

Changes look good, but it would be nice if someone with a darwin machine could confirm that it's safe to drop that JUCE patch.

Minor nit: the build was working before, there was a runtime issue. I'd rename the PR to `openshot-qt: fix runtime error` (or `startup error`).

ZHF: #403336

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
