From: "tobiasdiez" <tobiasdiez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sagemath: new meson build backend
Date: Thu, 12 Mar 2026 12:58:38 +0000
Message-ID: <405593.c4046569649@nixpkgs.nixlore.dev>
In-Reply-To: <405593@nixpkgs.nixlore.dev>
References: <405593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405593#issuecomment-4046569649
X-GitHub-Login: tobiasdiez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply.

1. The meson-logs.txt file should contain more information about what the error was. The first check is there to see if the maxima executable is available, afterwards it's also checks if ecl can load maxima (this is needed for sage).

2. Crosscompilation is not yet supported very well. There have been some fixes lately in this directly, mostly by @orlitzky. This is something we definitely would like to support better, so PRs are very much appreciated. If it only concerns a few executables (like gap) then I suggest you open first an issue at the sagemath repo where we then can discuss the best approach.
