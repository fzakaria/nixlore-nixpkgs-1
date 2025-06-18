From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnBerryDeps: "bad certificate format" error on macOS
Date: Wed, 18 Jun 2025 12:47:28 +0000
Message-ID: <415328.c2984059857@nixpkgs.nixlore.dev>
In-Reply-To: <415328@nixpkgs.nixlore.dev>
References: <415328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415328#issuecomment-2984059857
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem like the error message is coming from the rust code, maybe one of the dynamically linked libraries is the culprit.
Maybe one of the default macos frameworks.

I don't have a machine to test this on, unfortunately.
Maybe we should ask some other darwin users to see if they are also encountering this issue.
