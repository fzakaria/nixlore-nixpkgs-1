From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Mon, 04 Mar 2024 02:01:52 +0000
Message-ID: <275448.c1975524145@nixpkgs.nixlore.dev>
In-Reply-To: <275448@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#issuecomment-1975524145
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@malteneuss are you still interested in/do you still have time to move this forward? Would it be OK for someone else to pick it up?

For those who are interested in this functionality, I have a branch with a rough update of this branch to a more recent version of what's now called open-webui: https://github.com/mschwaig/nixpkgs/tree/open-webui
That branch is still in rough shape. I have no immediate plans to work on a PR (though that might change). Feel free to use it in this or another PR.

To me it looks like those more recent versions require also packaging some python (i think mostly for RAG), which blows up the scope a bit. Especially since some dependencies have not landed in nixpkgs yet.
I am also a bit concerned about some config options for privacy shipped as part of the Dockerfile, which is the kind of thing we would have to really pay attention to when updating this service: https://github.com/open-webui/open-webui/blob/eb51ad14e4caafda1c9fd24c4945044b8776a7a3/Dockerfile#L30C1-L31C22
