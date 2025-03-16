From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshot: use finalAttrs pattern
Date: Sun, 16 Mar 2025 17:48:44 +0000
Message-ID: <390438.c2727562867@nixpkgs.nixlore.dev>
In-Reply-To: <390438@nixpkgs.nixlore.dev>
References: <390438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390438#issuecomment-2727562867
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, however since I only maintain two go packages that are affected by this change (all other packages either already use the finalAttrs pattern or don't support it yet), I figured a "treewide" PR wouldn't be necessary here
