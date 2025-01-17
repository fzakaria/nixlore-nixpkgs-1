From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: do not include udev on Mac
Date: Fri, 17 Jan 2025 17:27:17 +0000
Message-ID: <374559.r2559584442@nixpkgs.nixlore.dev>
In-Reply-To: <374559@nixpkgs.nixlore.dev>
References: <374559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374559#pullrequestreview-2559584442
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

code-wise this looks good to me. I wonder how oshi works on macOS though. I don't have a mac to verify either. But this looks like it's correctly reverting the udev change for macOS only.

Reviewed-by: britter <britter@users.noreply.github.com>
