From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ocf-resource-agents
Date: Mon, 12 Feb 2024 13:57:40 +0000
Message-ID: <286752.c1938730133@nixpkgs.nixlore.dev>
In-Reply-To: <286752@nixpkgs.nixlore.dev>
References: <286752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286752#issuecomment-1938730133
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating ocf-resource-agents to latest git fixes this build failure.

I forked the fork in #208298 and added this commit to fix the issue on my side: https://github.com/matt1432/nixpkgs/commit/c23dfe7eababf4387a5d154a8a4a2336dd33e406
