From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.{langchain,langgraph}-* fix build errors introduced by mass update
Date: Sat, 02 Nov 2024 04:53:57 +0000
Message-ID: <353002.c2452866255@nixpkgs.nixlore.dev>
In-Reply-To: <353002@nixpkgs.nixlore.dev>
References: <353002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353002#issuecomment-2452866255
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure causes:
- sagemaker -- fix in #352444 
- mmcv -- No PR found
- mmengine -- No PR found

One or more of the above is a prerequisite for langgraph to build. However, langgraph builds fine from the command line, just not in nixpkgs-review.
