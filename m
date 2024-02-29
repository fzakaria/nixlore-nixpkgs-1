From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Thu, 29 Feb 2024 11:09:11 +0000
Message-ID: <292144.c1970905973@nixpkgs.nixlore.dev>
In-Reply-To: <292144@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#issuecomment-1970905973
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for putting in all the hard work and effort, @Sanskarzz, much appreciated! Overall I think this package looks good. Can you investigate why the tests fail and what is needed to make them succeed?

Here is my [kyverno-chainsaw-0.1.7.log](https://github.com/NixOS/nixpkgs/files/14446967/kyverno-chainsaw-0.1.7.log) from running `nix run nixpkgs#nixpkgs-review -- pr --print-result 292144`.
