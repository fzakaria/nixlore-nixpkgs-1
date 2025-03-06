From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Thu, 06 Mar 2025 08:16:40 +0000
Message-ID: <362414.c2703122245@nixpkgs.nixlore.dev>
In-Reply-To: <362414@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#issuecomment-2703122245
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 8.1.1, removed ci/OWNERS change, applied couple more build workarounds that showed up. ~~Darwin builds have a new unaddressed `-faligned-allocation` (opposite flag is already added, but maybe not in all contexts)~~ (fixed)
