From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astal: move source to a separate package
Date: Fri, 07 Mar 2025 11:43:02 +0000
Message-ID: <377238.r2667021651@nixpkgs.nixlore.dev>
In-Reply-To: <377238@nixpkgs.nixlore.dev>
References: <377238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377238#pullrequestreview-2667021651
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need another package for "source", this way source will be cached two times. One as a package another as the output of fetchFromGitHub.

~You can check how I implemented `scx` subpackages inheriting the same source.~

EDIT: maybe there's other ways....... than exposing this as a package?
