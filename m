From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.email-validator: 2.1.0 -> 2.1.1
Date: Wed, 06 Mar 2024 09:54:22 +0000
Message-ID: <293715.c1980487480@nixpkgs.nixlore.dev>
In-Reply-To: <293715@nixpkgs.nixlore.dev>
References: <293715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293715#issuecomment-1980487480
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check failure is:

> error: access to URI 'http://web.archive.org/web/20240306093519/https://codeload.github.com/JoshData/python-email-validator/tar.gz/refs/tags/v2.1.1' is forbidden in restricted mode

I was advised to use archive.org because upstream likes to push over the top of its tarballs, but clearly I haven't done it in the right way — any tips?
