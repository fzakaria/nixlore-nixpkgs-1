From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Mon, 15 Jan 2024 11:15:57 +0000
Message-ID: <275448.c1891956462@nixpkgs.nixlore.dev>
In-Reply-To: <275448@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#issuecomment-1891956462
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running this branch since yesterday.

Two things that I noticed were
1. that my existing model files disappeared. Probably this happens because I got `ollama` from the previous version of this branch before, and now I'm getting the one that got merged in the meantime and they store their models in different locations. I don't think that's an issue.
2. that long prompts made the connection between `ollama-web-ui` and `ollama` fail. I did not have enough time to look into this issue. If I have time I will test if the same thing also happens with `oterm` from this branch. I don't think thats an issue with this branch either.

Overall it seems to be running fine.

When you have added the extra config options that you still wanted to add I think you could remove the draft flag from this PR and at that point we can get someone to take a look who feels confident in reviewing the systemd services configs.
