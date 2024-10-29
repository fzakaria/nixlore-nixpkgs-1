From: "PapayaJackal" <PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mvt: init at 2.5.4
Date: Tue, 29 Oct 2024 13:01:11 +0000
Message-ID: <350078.c2444155296@nixpkgs.nixlore.dev>
In-Reply-To: <350078@nixpkgs.nixlore.dev>
References: <350078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350078#issuecomment-2444155296
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your feedback, @Aleksanaa, @alyssais.

I've implemented the changes you requested.

Additionally, I attempted to add `pytestCheckHook` to the main mvt package, but encountered an issue with the stix2-patterns package, which is broken due to a dependency on an incorrect version of antlr4-python3-runtime.

Since this is only a test dependency for mvt, I will work on resolving that issue separately before enabling the check input for this package.
