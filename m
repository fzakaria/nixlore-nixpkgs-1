From: "bbaserdem" <bbaserdem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: syncthing w/ CAP_CHOWN and CAP_FOWNER
Date: Mon, 27 Apr 2026 02:00:15 +0000
Message-ID: <338485.c4323705146@nixpkgs.nixlore.dev>
In-Reply-To: <338485@nixpkgs.nixlore.dev>
References: <338485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338485#issuecomment-4323705146
X-GitHub-Login: bbaserdem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll ping on this issue; it would be nice to resolve it. Right now, copyOwnershipFromParent doesn't work unless syncthing is a privileged user (which is not the best practice).
