From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix issue with DEV=true
Date: Thu, 03 Jul 2025 19:45:40 +0000
Message-ID: <422177.c3033424694@nixpkgs.nixlore.dev>
In-Reply-To: <422177@nixpkgs.nixlore.dev>
References: <422177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422177#issuecomment-3033424694
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I see an issue for this here: https://github.com/anthropics/claude-code/issues/2059

Curious why this is set in the first place. What is setting `DEV` to some non-falsy value in the first place?
