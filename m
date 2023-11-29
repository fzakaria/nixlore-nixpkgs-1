From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Wed, 29 Nov 2023 13:41:59 +0000
Message-ID: <269551.c1831920127@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1831920127
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tejing: I guess it make sense, thanks for the explanation. I'm curious, what makes it hard to implement on `i686-linux`? Just that the patch is not the same, or their is a fundamental difference?

@Atemu  Well it is different in term of technical solution, but not so much in term of problem (people often use a loader/binary at some hardcoded PATH, and get an obscure error in NixOs when using that path). I did mentioned the ideas I had in [this thread](https://discourse.nixos.org/t/add-bin-bash-to-avoid-unnecessary-pain/5673/60?u=tobiasbora), without getting any objection. I'm not saying that it should be addressed in this PR (let's solve one problem at once), but that it would be cool to have at some points to provide a better user experience.
