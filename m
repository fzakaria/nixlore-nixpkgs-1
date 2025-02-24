From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Mon, 24 Feb 2025 09:20:45 +0000
Message-ID: <383115.c2677829138@nixpkgs.nixlore.dev>
In-Reply-To: <383115@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#issuecomment-2677829138
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chayleaf 

> If `freenet` is fixed, this LGTM other than some minor stuff.

Yes after I added the jq filtering, the lockfile for `freenet` does not change when running the dependency update using the new way. So this is resolved.

I added a comment to explain why we're using dependency verification. Please take a look at my other comments/questions.

Thanks!
