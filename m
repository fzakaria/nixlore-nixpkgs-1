From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nltk-data: make searchable, add all downloadables
Date: Wed, 21 May 2025 23:04:13 +0000
Message-ID: <409482.r2859345246@nixpkgs.nixlore.dev>
In-Reply-To: <409482@nixpkgs.nixlore.dev>
References: <409482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409482#pullrequestreview-2859345246
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. It feels a bit odd to have all the `makeCorpus` etc. calls done manually instead of using something `map`-ish, but it isn't obvious to me how to do that in a concise way.

Reviewed-by: antonmosich <antonmosich@users.noreply.github.com>
