From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add mergify rules for nixpkgs
Date: Tue, 03 Dec 2024 14:42:42 +0000
Message-ID: <360340.c2514765224@nixpkgs.nixlore.dev>
In-Reply-To: <360340@nixpkgs.nixlore.dev>
References: <360340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360340#issuecomment-2514765224
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: Let's say an workflow only runs on certain paths, like https://github.com/NixOS/nixpkgs/pull/361447 (on `lib/*`), if we add that workflow as requirement for mergify, will it work on those PRs where this workflow will not even trigger?
