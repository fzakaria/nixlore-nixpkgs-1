From: "Morxemplum" <Morxemplum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcpelauncher-qt: Cant play multiplayer world and the audio is not working
Date: Tue, 11 Mar 2025 22:41:33 +0000
Message-ID: <380493.c2715862721@nixpkgs.nixlore.dev>
In-Reply-To: <380493@nixpkgs.nixlore.dev>
References: <380493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380493#issuecomment-2715862721
X-GitHub-Login: Morxemplum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So from what I'm reading from the logs, it seems like there's something happening with the web sockets that are forcing them to close the connection.

<s>Seeing as the [flatpak](https://flathub.org/apps/io.mrarm.mcpelauncher) has *already* been updated to use 1.2.0, that probably means the error you're experiencing with the Nix package is the bug that was found in 1.1.2 and has been fixed in 1.2.0; you've said that you don't experience this problem with the flatpak.

With this deduction, and the pull request updating mcpelauncher 1.2.0 being merged, I'd consider this issue FIXED.

Unless this issue can be reproduced in the updated Nixpkg, this issue can be closed.</s>

(Update: I can't read)
