From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cpplint
Date: Mon, 02 Sep 2024 12:21:01 +0000
Message-ID: <326332.c2324625400@nixpkgs.nixlore.dev>
In-Reply-To: <326332@nixpkgs.nixlore.dev>
References: <326332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326332#issuecomment-2324625400
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have it fixed in a PR: https://github.com/NixOS/nixpkgs/pull/331088
Unfortunately cpp-lint folks have not tagged a version yet, but it is working and stable as far as i can see, we use this PR already.

Any opinions on this?
