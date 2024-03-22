From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Libsystem`: `tar -xzf $downloadedFile` fails because file has been moved to `$renamed`
Date: Fri, 22 Mar 2024 16:56:06 +0000
Message-ID: <297765.c2015510770@nixpkgs.nixlore.dev>
In-Reply-To: <297765@nixpkgs.nixlore.dev>
References: <297765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297765#issuecomment-2015510770
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greg-compass that appears to be a different error.

I have written a bash script that reproduces the error: https://github.com/runeksvendsen/debug-nixpkgs-issue-288746/blob/07ba489a97514f38c546bbfd100bd86c7e08dcfe/build-darling.sh

And I have written a GitHub workflow that runs with a matrix of nixpkgs and macOS versions which shows it's been an issue since nixpkgs 22.05 on all macOS versions supported by GitHub actions: https://github.com/runeksvendsen/debug-nixpkgs-issue-288746/actions/runs/8389675492
