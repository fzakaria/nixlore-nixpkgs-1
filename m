From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vscode.nix
Date: Sun, 12 Nov 2023 20:53:54 +0000
Message-ID: <267097.c1807236351@nixpkgs.nixlore.dev>
In-Reply-To: <267097@nixpkgs.nixlore.dev>
References: <267097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267097#issuecomment-1807236351
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That update was already applied, but has not yet reached all channels.
https://github.com/NixOS/nixpkgs/pull/266555
https://nixpk.gs/pr-tracker.html?pr=266555

Also you likely want to check contribution.md, as your commit does not fit the guidelines and the PR was targeting the wrong branch.
Beside that it should also not eval correctly, as you did not update any hashes.
As future reference you may also want to check if there is a update script (vscode updates need quite some changes for version bumps), those scripts normally do all the changes needed.
