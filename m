From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Wed, 15 Oct 2025 20:02:02 +0000
Message-ID: <386401.c3408053454@nixpkgs.nixlore.dev>
In-Reply-To: <386401@nixpkgs.nixlore.dev>
References: <386401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386401#issuecomment-3408053454
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gjs has weird build behavior on my system too. The first build often fails (also in the Debugger stage btw) and requires a second build in a row, which then succeeds. Which shouldn't be possible as builds should be consistent and reproducible, but that's what happens.
