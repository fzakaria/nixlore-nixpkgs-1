From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] healthchecks: preserve `packageOverrides` for `python3` in the `<pkg>.override` interface
Date: Mon, 05 May 2025 00:13:33 +0000
Message-ID: <404227.c2849605859@nixpkgs.nixlore.dev>
In-Reply-To: <404227@nixpkgs.nixlore.dev>
References: <404227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404227#issuecomment-2849605859
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`healthchecks.tests.healthchecks` fails on x86_64-linux.

Since its `drvPath` doesn't change before and after this change, the build failure is not a regression of this PR.
