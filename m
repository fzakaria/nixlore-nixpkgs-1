From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: valkey
Date: Tue, 12 May 2026 08:58:43 +0000
Message-ID: <387010.c4428909812@nixpkgs.nixlore.dev>
In-Reply-To: <387010@nixpkgs.nixlore.dev>
References: <387010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387010#issuecomment-4428909812
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My system tried the whole night and didn't manage to pass the test. I did not work on the doCheck = false that doridian provided.

Try https://github.com/NixOS/nixpkgs/pull/519263.  I prefer not to disable all checks.
