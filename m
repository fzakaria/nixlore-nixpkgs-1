From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/calibre-web: broken with `packaging<24,>=21 not satisfied by version 24.0`
Date: Tue, 09 Apr 2024 15:28:52 +0000
Message-ID: <302829.c2045485404@nixpkgs.nixlore.dev>
In-Reply-To: <302829@nixpkgs.nixlore.dev>
References: <302829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302829#issuecomment-2045485404
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're absolutely correct; `python3Packages.limits` was indeed the culprit, and the update in 17cf3283e19cfbca062ec02542dc3456479037f7 rectified the issue with the build of `calibre-web` (which continues to build successfully on the current master branch).
