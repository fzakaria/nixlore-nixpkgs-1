From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyexcel-ods, pythonPackages.pyexcel-xls: migrate to pynose, pep517 builder
Date: Tue, 09 Jul 2024 15:02:04 +0000
Message-ID: <325825.r2166589723@nixpkgs.nixlore.dev>
In-Reply-To: <325825@nixpkgs.nixlore.dev>
References: <325825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325825#pullrequestreview-2166589723
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't use pynose: https://github.com/NixOS/nixpkgs/pull/325669
Try using `pytestCheckHook` instead. You'll have to write a patch as in https://github.com/NixOS/nixpkgs/pull/325847.
