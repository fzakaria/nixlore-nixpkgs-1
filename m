From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: Expose checkValidity and add to all-packages
Date: Thu, 23 Jan 2025 12:54:58 +0000
Message-ID: <339597.c2609739444@nixpkgs.nixlore.dev>
In-Reply-To: <339597@nixpkgs.nixlore.dev>
References: <339597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339597#issuecomment-2609739444
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval, because checkMeta expects `hostPlatform` to be passed.

https://github.com/NixOS/nixpkgs/actions/runs/12929570543/job/36059219164?pr=376113
