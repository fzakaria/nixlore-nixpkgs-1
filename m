From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocm{5,6}: use elfutils instead of abandoned libelf
Date: Fri, 17 May 2024 16:45:35 +0000
Message-ID: <311442.c2117989290@nixpkgs.nixlore.dev>
In-Reply-To: <311442@nixpkgs.nixlore.dev>
References: <311442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311442#issuecomment-2117989290
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault other than build and the check phases of the artifacts, no, as I do not have a Radeon card.

I haven't found a regression in these transformations to date -- see the linked issue for all the previous PRs in the same vein -- giving me a lot of faith that this too will work. But testing the actual product is worth it, and I'm fine delaying until such a test is done.
