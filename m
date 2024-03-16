From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.references: use `runNixOSTest` instead of `nixosTest`
Date: Sat, 16 Mar 2024 20:09:25 +0000
Message-ID: <292759.c2002113185@nixpkgs.nixlore.dev>
In-Reply-To: <292759@nixpkgs.nixlore.dev>
References: <292759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292759#issuecomment-2002113185
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hard-code the attribute path (`tests.trivial-builders.references.testScriptBin`). Changing attribute name / attribute path itself is expected to involve manual fixes. Let's keep it simple.
