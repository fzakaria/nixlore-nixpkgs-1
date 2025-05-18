From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Sun, 18 May 2025 08:49:00 +0000
Message-ID: <402019.c2888863841@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#issuecomment-2888863841
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope! These are different packages and should keep their separate commits. The individual commits for each package probably should be squashed into one commit per package, but this is no means a requirement. See https://github.com/NixOS/nixpkgs/issues/347586

Agreed on that.

Well meant just per package as each has several changes so that there's just one `depthai-core` and another for `depthai-data`. IMHO I don't see benefit in keeping both the `alpha14` and `alpha15` versions as there are alpha.
