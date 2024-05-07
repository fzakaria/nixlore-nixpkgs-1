From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Tue, 07 May 2024 22:10:32 +0000
Message-ID: <275448.c2099399145@nixpkgs.nixlore.dev>
In-Reply-To: <275448@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#issuecomment-2099399145
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kreyren

As far as I remember the chat functionality is working on my branch (linked above).
I have not tested that RAG is working yet, which is the feature that made adding all that python necessary.
Some of the python dependencies had to be packaged, some had open PRs which might have been closed in the mean time.

I do not have a lot of time to look into this in the next two weeks.
My next steps would have been to take another look at my branch with the goal of opening a draft PR once I get to it, maybe rebase onto recent master and try to build a newer version of the package, but if someone else wants to pick this up and open a PR in the mean time, go ahead.

I would recommend that you use my branch as a starting point.
