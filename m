From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs-minify: disable tests to fix build
Date: Tue, 24 Oct 2023 08:55:13 +0000
Message-ID: <263084.c1776797577@nixpkgs.nixlore.dev>
In-Reply-To: <263084@nixpkgs.nixlore.dev>
References: <263084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263084#issuecomment-1776797577
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that you just want to unblock your system upgrade.

However, giving in by disabling tests and risking that this package remains plainly broken is a risk that is also not great.
In the github actions of the project you can see that they have broken tests, too.
https://github.com/byrnereese/mkdocs-minify-plugin/actions

May i ask you to downgrade the package to 0.7.0, where the tests seem to be fine, and if that works, we have a much nicer solution?
