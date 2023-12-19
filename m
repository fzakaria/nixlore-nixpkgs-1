From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix darwin build
Date: Tue, 19 Dec 2023 13:43:22 +0000
Message-ID: <275377.c1862784061@nixpkgs.nixlore.dev>
In-Reply-To: <275377@nixpkgs.nixlore.dev>
References: <275377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275377#issuecomment-1862784061
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok so lld was an issue. I've tried providing lld but if that doesn't work I guess I'll just fix the substitute that removes it
lmk if that works ok now @xanderio  :)
I don't have a macos vm at the moment
