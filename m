From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-upstream: init at 1.1.0
Date: Sat, 30 Mar 2024 01:27:14 +0000
Message-ID: <299851.c2027861345@nixpkgs.nixlore.dev>
In-Reply-To: <299851@nixpkgs.nixlore.dev>
References: <299851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299851#issuecomment-2027861345
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this relies on git being in PATH, either use wrapProgram or use sed to make the Command call use the store path of git.
