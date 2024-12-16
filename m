From: "Spiker985" <Spiker985@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] megasync: 4.9.1.0 -> 5.6.1.0
Date: Mon, 16 Dec 2024 11:10:15 +0000
Message-ID: <352162.c2545323707@nixpkgs.nixlore.dev>
In-Reply-To: <352162@nixpkgs.nixlore.dev>
References: <352162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352162#issuecomment-2545323707
X-GitHub-Login: Spiker985
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is required for [megasync to figure out dpi](https://github.com/meganz/MEGAsync/blob/0ac3774efc2e6de5849d97e6dad6c552dc5b17f5/src/MEGASync/ScaleFactorManager.cpp#L15)

Makes sense, is there any way to add it as a dependency as part of the package, since it's required for use? I have no concept as to if that's possible or not
