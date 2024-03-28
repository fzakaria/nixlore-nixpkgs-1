From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: interpolate src.rev into meta.changelog instead of version
Date: Thu, 28 Mar 2024 00:55:42 +0000
Message-ID: <299597.c2024216208@nixpkgs.nixlore.dev>
In-Reply-To: <299597@nixpkgs.nixlore.dev>
References: <299597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299597#issuecomment-2024216208
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. But this might not work if the changelog refers to GitHub release notes where `refs/tags/v${version}` doesn't work.
