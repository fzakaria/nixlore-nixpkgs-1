From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.langchain-tests: 0.3.8 -> 0.3.33
Date: Thu, 06 Feb 2025 22:02:00 +0000
Message-ID: <379090.c2641158191@nixpkgs.nixlore.dev>
In-Reply-To: <379090@nixpkgs.nixlore.dev>
References: <379090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379090#issuecomment-2641158191
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`langchain-tests` depends on `langchain-core @ 0.3.3` (currently 0.3.1) and is a dependency for newer releases. 

The langchain-tests update is in service of langchain package updates coming in a week or so. They're currently at the rc1 stage. 

Rather than triger a cascade of minor updates (when a major one is coming), let's revisit after the next langchain release and keep an eye on #379898
