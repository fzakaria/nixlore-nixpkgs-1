From: "sleepy-nols" <sleepy-nols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich-machine-learning: huggingface-hub permissions error
Date: Sun, 22 Jun 2025 16:39:25 +0000
Message-ID: <418799.c2994309390@nixpkgs.nixlore.dev>
In-Reply-To: <418799@nixpkgs.nixlore.dev>
References: <418799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418799#issuecomment-2994309390
X-GitHub-Login: sleepy-nols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so it seems like the issue was introduced in d2bb43f6c969e3c8b4d49c19aca105360dc807d8 (1.135.0)

f65e98efc0028c7a9e647e03bd7906366b4de6ab error
d2bb43f6c969e3c8b4d49c19aca105360dc807d8 error
56632eb784483ae5e747a54ff5298f0f4c219d1b working
951225149718c7596738df85268acc7ac955ce6d working

The issue only occurs on new installs, not on from previous versions upgraded installs. 
I guess that the upstream changed something like the huggingface-hub download path. I don't know how to continue further though.
