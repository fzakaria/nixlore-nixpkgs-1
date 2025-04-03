From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Thu, 03 Apr 2025 07:04:14 +0000
Message-ID: <395656.r2738732510@nixpkgs.nixlore.dev>
In-Reply-To: <395656@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#pullrequestreview-2738732510
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is still not in line with the contributing guide and I think you haven't addressed all the comments (namely, use `buildPythonApplication` instead of `mkDerivation`). This PR must contain only 1 single commit at the end, properly formatted. Your PR title is still incorrect.

If you need help, just let us know.

I'll set the PR back to draft.

edit: here's the link to the guide, just in case you cannot find it: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
