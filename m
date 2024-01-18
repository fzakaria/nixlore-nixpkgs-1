From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.gradle cannot be used as Gradle distribution in IntelliJ IDEs
Date: Thu, 18 Jan 2024 15:34:27 +0000
Message-ID: <281637.c1898709587@nixpkgs.nixlore.dev>
In-Reply-To: <281637@nixpkgs.nixlore.dev>
References: <281637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281637#issuecomment-1898709587
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/etc/profiles/per-user/$USER/lib/gradle` seems to do the trick, thanks for the tip.
