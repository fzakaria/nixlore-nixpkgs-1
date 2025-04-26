From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sarif-converter: init at 0.9.4
Date: Sat, 26 Apr 2025 12:59:44 +0000
Message-ID: <400882.c2832142875@nixpkgs.nixlore.dev>
In-Reply-To: <400882@nixpkgs.nixlore.dev>
References: <400882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400882#issuecomment-2832142875
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `versionCheckHook` but I couldn't quickly get it to fail, so I went with the passthru tester instead which worked immediately. And yes, you'd need to build `sarif-converter.tests` to verify, usually something that ofBorg does.
