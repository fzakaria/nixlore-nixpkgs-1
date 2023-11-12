From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsrsasign: init at 10.8.6
Date: Sun, 12 Nov 2023 11:32:48 +0000
Message-ID: <267026.c1807099508@nixpkgs.nixlore.dev>
In-Reply-To: <267026@nixpkgs.nixlore.dev>
References: <267026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267026#issuecomment-1807099508
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with packaging `jsrsasign` using `buildNpmPackage` is that there does not seem to be a `package-lock.json` file in the Github repo (https://github.com/kjur/jsrsasign). If you have any ideas or suggestions on how I could possibly package this, I'd love to hear them @linsui
