From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Wed, 01 Jan 2025 19:17:36 +0000
Message-ID: <369956.r2526900396@nixpkgs.nixlore.dev>
In-Reply-To: <369956@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#pullrequestreview-2526900396
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It builds again.
Two comments:
1. Using the `effectiveStdenv` solution needs to be re-implemented for every package that has CUDA support. I.e. ucc is only the first package in line to be fixed (?)
3. This PR contains a lot of different changes, all in one commit. It would be easier to read if formatting and pure cleanups would be in separate commits.
