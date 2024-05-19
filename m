From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.1.31 -> 0.1.38
Date: Sun, 19 May 2024 10:10:25 +0000
Message-ID: <312608.c2119179565@nixpkgs.nixlore.dev>
In-Reply-To: <312608@nixpkgs.nixlore.dev>
References: <312608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312608#issuecomment-2119179565
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Since I'm not entirely confident that 0.1.38 will have complete compatibility with 0.1.31 as far as rocm is concerned (some specific gpus could possibly lose support, for example), I was planning to wait until after the stable release of nixos 24.05, to prevent the possibility of a breaking change getting into 24.05. This should only take a few days, as according to #303285 the release-24.05 branch is planned to be created on 2024-05-22, and new merges into master won't get into 24.05 after that, if my understanding is correct.

If you think I specifically should try to get this pr into the next stable release, could you explain your reasoning? I'm not particularly comfortable with the possibility of merging a breaking change into the next stable release at the last moment, even if it's relatively unlikely. Since this isn't a particularly urgent change, it seems perfectly reasonable to wait a few days and merge it into the next unstable, where breaking changes are more tolerable. And now that I've gotten committer privileges, I won't have to bother you to actually merge it when I think it's ready, since I have your approval. It can always be backported later, maybe after a month with no issues?
