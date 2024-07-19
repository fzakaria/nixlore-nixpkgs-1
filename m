From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.26.2
Date: Fri, 19 Jul 2024 23:27:53 +0000
Message-ID: <286658.c2240646353@nixpkgs.nixlore.dev>
In-Reply-To: <286658@nixpkgs.nixlore.dev>
References: <286658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286658#issuecomment-2240646353
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set_commit_id.patch and postFetch is necessary because one of the tests checks that the commit ID is set. `-x spotlessCheck` is useful too if you ever want to get tests to work. I'm not setting `gradleBuildTask` at all so it defaults to `assemble`. And `JAVA_TOOL_OPTIONS = "-Dfile.encoding=utf-8";` was necessary for javadoc generation, which granted may not be included in the final jar.
