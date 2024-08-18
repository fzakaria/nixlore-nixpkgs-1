From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: create `env-vars` file before writing data to it
Date: Sun, 18 Aug 2024 12:45:41 +0000
Message-ID: <335593.c2295249503@nixpkgs.nixlore.dev>
In-Reply-To: <335593@nixpkgs.nixlore.dev>
References: <335593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335593#issuecomment-2295249503
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nit on the comment (English), consider: 

> On darwin, install(1) cannot be called with /dev/stdin or fd from process substitution

Could also consider adding a link to the issue.
