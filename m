From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Sat, 16 Mar 2024 15:19:56 +0000
Message-ID: <295946.r1941048386@nixpkgs.nixlore.dev>
In-Reply-To: <295946@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#pullrequestreview-1941048386
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for the single-comment spam, bad habit.

Approved because it's overall a great improvement, but recommend not to overdo it, even if it's tempting. Specifically I mean removing `rec` attrsets. They are usually sensible as they are.

My comments are rather questions or soft suggestions, feel free to follow or not.

Reviewed-by: fricklerhandwerk <fricklerhandwerk@users.noreply.github.com>
