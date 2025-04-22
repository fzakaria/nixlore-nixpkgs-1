From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Tue, 22 Apr 2025 11:13:14 +0000
Message-ID: <400760.c2820987981@nixpkgs.nixlore.dev>
In-Reply-To: <400760@nixpkgs.nixlore.dev>
References: <400760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400760#issuecomment-2820987981
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Guelakais it's clear you have a vested interest in packaging `colcon`-adjacent software and other Python modules. This is good.
> 
> I know that first contributions are difficult, that nix (the language) is sporadically documented, and that many of these review comments may seem nitpicky at first.
> 
> Please understand that reviewers are interested in seeing your PRs succeed! If we weren't, then we simply wouldn't open them, and leave them to other reviewers, or in the worst case, leave them to fall into the black hole that is the nixpkgs PR list.
> 
> When you feel you are in the right, try to stick to technical arguments or link to documentation that support your position. Reviewers will usually undo their criticism, and agree with you. Some may even thank you for pointing out something new for them (I know I do).
> 
> On a final note, perhaps consider reducing the amount of concurrently open PRs, as this leads to increased duplicate feedback across PRs. The benefit of this is that your PRs can be merged more quickly / get rejected less, as your contributions will start with a higher technical quality. Because of this you will save time by not having to incorporate the same feedback multiple times across PRs.
> 
> I leave that up to you 😄

Thank you. Yes, I have currently made it my task to get `colcon` into `nixpkgs`, as I am actively working with it. I develop with `ros2` and have many years of experience with it. `Colcon` is the build tool of `ros2`. Consequently, `Colcon` is fundamentally important if you want to develop with `ros2` in a `nix` environment. Ok. I will start by finalising all my python pull requests before I make any more. I also want to improve my submissions of course, as I actively work with `nix` and do all my homework with it.

I have already noticed that my colcon specific pull requests lead to problems, because of course there are a lot of change operations in `pkgs/toplevel/python-packages.nix`. Python package declarations, especially those in the colcon environment, are very similar. Is it possible to pack several package declarations into one pull request?
