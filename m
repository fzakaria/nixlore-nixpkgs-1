From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.sh (test timeout)
Date: Wed, 26 Mar 2025 06:53:02 +0000
Message-ID: <360987.c2753402955@nixpkgs.nixlore.dev>
In-Reply-To: <360987@nixpkgs.nixlore.dev>
References: <360987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360987#issuecomment-2753402955
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for confirming the issue.

(note for labeling: the issue *is* related to reproducible builds, since this is a timing/performance dependent bug. Builds should be reproducible on CPUs of any speed.)
