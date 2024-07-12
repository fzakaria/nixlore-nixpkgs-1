From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: picard
Date: Fri, 12 Jul 2024 06:32:41 +0000
Message-ID: <325946.c2224887723@nixpkgs.nixlore.dev>
In-Reply-To: <325946@nixpkgs.nixlore.dev>
References: <325946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325946#issuecomment-2224887723
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, `picard` was "fixed" by switching to Python 3.11 at https://github.com/NixOS/nixpkgs/commit/ed05b6c9aab0819e514a4b0d71ccd2f8e9015177 . Hopefully I'll remember to switch back to Python 3.12 when the picard's maintainers will publish a new release and https://github.com/NixOS/nixpkgs/pull/325893 will be merged to `master` by then.
