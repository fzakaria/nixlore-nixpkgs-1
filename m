From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 24.0.3 -> 24.0.4
Date: Tue, 09 Apr 2024 06:45:12 +0000
Message-ID: <301941.c2044258582@nixpkgs.nixlore.dev>
In-Reply-To: <301941@nixpkgs.nixlore.dev>
References: <301941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301941#issuecomment-2044258582
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was actually a bug in meson that triggers in mesa. Here is a fix: https://github.com/NixOS/nixpkgs/pull/299031/commits/e3f6f5742facac13428354c6fca13abac32738e1 will make it a PR.
