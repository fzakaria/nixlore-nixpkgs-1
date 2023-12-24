From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.bindgenHook: allow overriding clang
Date: Sun, 24 Dec 2023 10:14:56 +0000
Message-ID: <276390.c1868481709@nixpkgs.nixlore.dev>
In-Reply-To: <276390@nixpkgs.nixlore.dev>
References: <276390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276390#issuecomment-1868481709
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the best course of action is for me to fix my other PR so that it doesn't need an overridden clang version, and leave this for when there are multiple packages that would benefit from this and for people, who actually have a darwin machine to test on.
