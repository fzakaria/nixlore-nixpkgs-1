From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: fix use for cross
Date: Sun, 04 May 2025 15:19:48 +0000
Message-ID: <398518.c2849273248@nixpkgs.nixlore.dev>
In-Reply-To: <398518@nixpkgs.nixlore.dev>
References: <398518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398518#issuecomment-2849273248
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also broke a custom package of mine where I override pnpm to use node 22
