From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Sun, 28 Jan 2024 17:25:03 +0000
Message-ID: <262152.c1913667266@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1913667266
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to open a new issue for that. Using bazel from nixpkgs correctly is very hard, both with or without `buildBazelPackage`, I've opened an issue for the overarching problems that affect all build tools from nix when used outside of nix (https://github.com/NixOS/nixpkgs/issues/185742), but if you have a more scoped down issue in mind that would be good to open that too.
