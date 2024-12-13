From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Fri, 13 Dec 2024 17:25:09 +0000
Message-ID: <350966.c2541915493@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2541915493
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @joygnu I managed to update to version 0.5.16 could you please test it out and let me know, also try adding java to your machine n see if it works and launches minecraft.
> 
> I was able to launch the client by setting the Java path in the `.config/noriskclient/options.json` file, but I encountered a GLFW error. Here are the logs: https://kappa.lol/F4sj8 and here’s a video of me launching the client: https://kappa.lol/OHZmb.

What if you try adding glfw to your environment as well and see how it works.
