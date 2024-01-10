From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fortran tight-binding ecosystem: enable static/dynamic builds depending on hostPlatform
Date: Wed, 10 Jan 2024 17:00:50 +0000
Message-ID: <280045.r1813694239@nixpkgs.nixlore.dev>
In-Reply-To: <280045@nixpkgs.nixlore.dev>
References: <280045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280045#pullrequestreview-1813694239
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe not fully on topic for this PR: you could also consider to convert the packages to split output. This would save some space in the run time closure (and make caching more efficient).
e.g. add `outputs = [ "out" "dev" ];`
