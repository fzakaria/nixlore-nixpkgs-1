From: "cherryman" <cherryman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli
Date: Wed, 13 Aug 2025 16:00:32 +0000
Message-ID: <339576.c3184506177@nixpkgs.nixlore.dev>
In-Reply-To: <339576@nixpkgs.nixlore.dev>
References: <339576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339576#issuecomment-3184506177
X-GitHub-Login: cherryman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version bump to `v2025.7.0` should fix this. i haven't been able to get the derivation to work though unfortunately, someone more familiar with `buildNpmPackage` should give it a shot. 

maybe @dotlambda since they're marked as maintainer?
