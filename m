From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 4.9.1 -> 4.19.2, gradio-client: 0.7.3 -> 0.10.1
Date: Fri, 01 Mar 2024 00:36:37 +0000
Message-ID: <292195.c1972221234@nixpkgs.nixlore.dev>
In-Reply-To: <292195@nixpkgs.nixlore.dev>
References: <292195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292195#issuecomment-1972221234
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tricky question is what to do about 23.11. I think a 3.x -> 4.x bump is too much and would favour marking it with `knownVulnerabilities` instead. We _can_ also introduce a `gradio_4` package for people who are happy switching, but because the python package set is so tightly knit I'm wondering whether to somehow give users a pointer towards using a overlay to make their `gradio = gradio_4`...
