From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nglview: init at 3.1.4
Date: Fri, 14 Mar 2025 21:24:18 +0000
Message-ID: <370257.c2725807906@nixpkgs.nixlore.dev>
In-Reply-To: <370257@nixpkgs.nixlore.dev>
References: <370257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370257#issuecomment-2725807906
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For two reasons mostly:

- merge commits that resolve conflicts can't be backported to the stable branch
- merging both to and from the master branch makes bisections much harder

And it keeps the commit history neat.
