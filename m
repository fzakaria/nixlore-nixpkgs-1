From: "greg-ivrtg" <greg-ivrtg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fyne: deprecated repo
Date: Sun, 15 Jun 2025 23:45:38 +0000
Message-ID: <414881.c2974764682@nixpkgs.nixlore.dev>
In-Reply-To: <414881@nixpkgs.nixlore.dev>
References: <414881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414881#issuecomment-2974764682
X-GitHub-Login: greg-ivrtg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've bumped my branch to point to the latest tag out of that repository. But the versioning is now very wonky. The tool had previously been tracking with the Fyne library itself. Now it wants to step backwards to version 1.26.1 from version 2.x. I don't know what this might do to any version tracking software, but it's going to be some bananas-style nonsense from my guess! The tag version doesn't change the vendored hash, but does update the exact app source a little.

[Draft PR](https://github.com/NixOS/nixpkgs/pull/417095). Hoping someone with more knowledge can say what exactly I need to do, if anything, to make the version change copacetic.
