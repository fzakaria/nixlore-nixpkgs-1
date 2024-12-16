From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindiff: init at 8
Date: Mon, 16 Dec 2024 23:03:46 +0000
Message-ID: <359126.c2547065672@nixpkgs.nixlore.dev>
In-Reply-To: <359126@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126#issuecomment-2547065672
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or... would it be possible to build everything from source and then only load the UI.jar from the binary releases?

That's "brave". Sadly, the binary release is quite old, with no update on the horizon (not a single update since open-source release). I'm not sure if ABI stays stable enough. We could have 2 packages, but:

1) is it worth maintaining 2 versions of the same package?
2) naming. bindiff "binary-distribution" will probably also provide headless features. Maybe `fromGit` or `fromSource`? (I'm thinking of `-git` vs `-bin` archlinux packages).
