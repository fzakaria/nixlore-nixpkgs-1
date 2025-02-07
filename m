From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: 1.26.0
Date: Fri, 07 Feb 2025 11:45:59 +0000
Message-ID: <379990.c2642708072@nixpkgs.nixlore.dev>
In-Reply-To: <379990@nixpkgs.nixlore.dev>
References: <379990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379990#issuecomment-2642708072
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes. Thanks for detecting the issue and presenting fixes @jcaesar 

> not merge this but revert the version bump.

Agreed. I'd rather wait for upstream to settle down rather than play chase: https://github.com/NixOS/nixpkgs/pull/380060

I'd say this PR can be repurposed to bump to 1.26 when that's safe? 
Maybe also include a comment next to the source hash about unstable upstream tags to warn future reviewers?
