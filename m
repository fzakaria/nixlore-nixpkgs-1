From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: add `hostPkgs`
Date: Fri, 13 Dec 2024 17:09:06 +0000
Message-ID: <352946.c2541885013@nixpkgs.nixlore.dev>
In-Reply-To: <352946@nixpkgs.nixlore.dev>
References: <352946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352946#issuecomment-2541885013
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll add a branch to the code to revert Darwin to 9p while Linux can use using virtiofs 😃

Who knows, maybe there will be a way to use virtiofs on Darwin in the future.
