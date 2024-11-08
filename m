From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbao: init at 2.0.3
Date: Fri, 08 Nov 2024 01:26:56 +0000
Message-ID: <354366.c2463570064@nixpkgs.nixlore.dev>
In-Reply-To: <354366@nixpkgs.nixlore.dev>
References: <354366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354366#issuecomment-2463570064
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not comfortable with the `postInstall = ` stuff. Not convinced any of this is required. And it doesn't seem to be having the intended affect. Might remove it.

* rename binary to baob. Maybe I need this. For some reason it builds as `bin/openbaob` but documentation seems to refer to `bin/baob`.
* bash autocompletions - don't see this in upstream code anywhere.
* wrapper to add gawk and glibc to path - don't think it is required. And wrapper didn't actually do anything.
