From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Migrate rev -> tag batch 1
Date: Thu, 19 Jun 2025 19:51:52 +0000
Message-ID: <418147.c2989035250@nixpkgs.nixlore.dev>
In-Reply-To: <418147@nixpkgs.nixlore.dev>
References: <418147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418147#issuecomment-2989035250
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> That's precisely wrong. If the version attribute is not a human readable version (aka, a hash), then switching to `tag` is wrong. Can you please clarify again? I guess you meant that all the versions attributes are human readable tags (aka, not a git commit id)?

yes I confirm the versions are human readable, but what makes me sure the tags didn't move is the existence of sha-256 beside the tags. I already approved. 🙂
