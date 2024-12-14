From: "joygnu" <joygnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Sat, 14 Dec 2024 15:51:59 +0000
Message-ID: <350966.c2543163826@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2543163826
X-GitHub-Login: joygnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @joygnu I managed to update to version 0.5.16 could you please test it out and let me know, also try adding java to your machine n see if it works and launches minecraft.
> > 
> > 
> > I was able to launch the client by setting the Java path in the `.config/noriskclient/options.json` file, but I encountered a GLFW error. Here are the logs: https://kappa.lol/F4sj8 and here’s a video of me launching the client: https://kappa.lol/OHZmb.
> 
> What if you try adding glfw to your environment as well and see how it works.

The error persists even after adding GLFW to my environment: https://kappa.lol/JfpKo.
