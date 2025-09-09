From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Tue, 09 Sep 2025 19:26:49 +0000
Message-ID: <293498.c3272006127@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#issuecomment-3272006127
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance this feels more suitable for the checkPhase and either if `ls -lsa` isn't suitable enough I'd like to suggest to add `-depth 2` to the `find` command and/or pipe it to `head -100` to limit the error output somewhat.

What do you think?
