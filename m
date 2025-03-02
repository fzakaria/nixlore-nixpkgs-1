From: "mackereldev" <mackereldev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdragon-docker: init at 12.0.4
Date: Sun, 02 Mar 2025 06:36:22 +0000
Message-ID: <386309.c2692585199@nixpkgs.nixlore.dev>
In-Reply-To: <386309@nixpkgs.nixlore.dev>
References: <386309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386309#issuecomment-2692585199
X-GitHub-Login: mackereldev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some manual testing for almost all commands besides `disasm`, since I'm not knowledgeable enough on this topic to test it. All tested commands work as expected, except for swapping the `libdragon` branch of an existing `libdragon-docker` container. Via the [source's instructions](https://github.com/anacierdem/libdragon-docker?tab=readme-ov-file#switching-to-a-different-branch-of-libdragon), the tool doesn't seem to update the docker image used by the container, which I've checked using `sudo docker container ls`. It uses the correct image only if [the project is initialised with the branch specified](https://github.com/anacierdem/libdragon-docker?tab=readme-ov-file#using-a-different-libdragon-branch). Though of course, I could be missing something obvious here.
