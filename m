From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sooperlooper: unbreak, moderinize
Date: Tue, 15 Apr 2025 15:48:27 +0000
Message-ID: <398722.c2806477070@nixpkgs.nixlore.dev>
In-Reply-To: <398722@nixpkgs.nixlore.dev>
References: <398722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398722#issuecomment-2806477070
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, the PR is good to be merged for me! The rest is just curiosity:

> It makes overriding the version also effect the tag.

Yeah, but is it something we really want for `src`? Overriding the version would break the src since the hash would be invalid… (that's what I meant by less robust) and it is also a bit less efficient apparently. But anyway, it is not important, just curiosity. PR can be merged.
