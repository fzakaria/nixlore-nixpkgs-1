From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ceedling - Use Ruby 3.0 instead of latest
Date: Thu, 09 Nov 2023 14:10:26 +0000
Message-ID: <262150.r1722635351@nixpkgs.nixlore.dev>
In-Reply-To: <262150@nixpkgs.nixlore.dev>
References: <262150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262150#pullrequestreview-1722635351
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix looks good to me. Please change your commit message to adhere to https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

Issue can be reproduced with `ceedling example blinky && cd blinky && ceedling`.

`master` ceedling: `/lib/ruby/3.1.0/psych/visitors/to_ruby.rb:430:in visit_Psych_Nodes_Alias': Unknown alias: common_defines (Psych::BadAlias)`

This PR: (no such error)
