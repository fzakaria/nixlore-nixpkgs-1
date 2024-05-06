From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: waybar-0.10.2 - aarch64 with asahi
Date: Mon, 06 May 2024 21:07:05 +0000
Message-ID: <309639.c2096919370@nixpkgs.nixlore.dev>
In-Reply-To: <309639@nixpkgs.nixlore.dev>
References: <309639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309639#issuecomment-2096919370
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly that commit then fixed it https://github.com/NixOS/nixpkgs/commit/a4deb172a4934762b6d2f7f52057d47cbf7720b4 . That bump was merged quite recently

You could double check if the master version is 0.10.3 on your end with the overlay.

Here is a link to track the build status of that pr http://nixpk.gs/pr-tracker.html?pr=309516

As there is no action left here (beside waiting), on could already close the issue on my personal opinion.
