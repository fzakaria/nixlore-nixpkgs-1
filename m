From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zed-editor
Date: Sat, 05 Jul 2025 10:00:50 +0000
Message-ID: <422673.c3038667036@nixpkgs.nixlore.dev>
In-Reply-To: <422673@nixpkgs.nixlore.dev>
References: <422673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422673#issuecomment-3038667036
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `checkpointBuild`, it does not appear to be used by any package in nixpkgs, so I'm reluctant for zed-editor to be the first / fight over whether using it for in-tree packages is acceptable.
