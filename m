From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ixgbe: 6.0.6
Date: Sun, 18 May 2025 20:02:22 +0000
Message-ID: <401348.c2889182932@nixpkgs.nixlore.dev>
In-Reply-To: <401348@nixpkgs.nixlore.dev>
References: <401348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401348#issuecomment-2889182932
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amozeo Thanks for your reply and your appreciation. 

So the thing is, that I am incredibly busy, and that it is already quite time consuming to even manage my nixos instances. I can be the package's maintainer, if being its maintainer means nothing but running all necessary commands and maybe fixing the default.nix file on a version update from intel. 

But I have no time to read myself into nixos' guidelines or getting acquainted with whatever is currently the preferred way of doing things. I just copied another module and adapted it. And that's the only way that is feasible for me at this point in time. I will not be doing this often, so I won't be needing this knowledge often, and I don't have the time to refresh AND update it whenever I might need to add a module.

I made a mistake in simply changing changing the base from 24.11 to master in the pull request on github, so this is probably the reason it fails to build. 

This by the way hints to another reason, why contributing is difficult for me. I am only running stable and won't ever be running master. I understand it is not feasible to contribute to stable without contributing to master also and backporting, which is even more difficult to read myself into.

So, all I can do is provide what works in 24.11 with a pull request, and someone more competent at nixpkgs internals and who is up to date with things could integrate it into master.

I do have a suggestion however for how the hurdles on contributing could be lessened:

Create a tutorial that integrates a new module (maybe multiple tutorials for different kinds of modules or integrations):

- that is the single reference point linked to everywhere on how to create a new module (currently there are multiple wiki pages, and there are numerous .md files, and unless you are well within things you'll have no idea which of those are up to date)
- that is always kept up to date, always using the latest preferred way of doing things
- that highlights and contains formatting as is currently proper
- that is complete, so if I create a derivate of its source for some new module it will work and it will fulfill all requirements
- that concise, so that it does not take me much time to run through it
- that is based on stable, because most people use stable, and if they want to contribute a new module, they will likely have added it to their local stable instance
- that includes how the commit messages must be formatted
- that includes all steps for dummys on how to then commit and create a pull request

Then the core team can take those contributions and adapt them for master, forward port so to speak, and make them part of the next release.

I would have avoided literally all the issues you named (except the build failure) if there was such a tutorial. And I would not have spent any more time than I did by searching for a suitable module that I could derivate. You would have had a useful contribution, that would have simply needed embellishment. Embellishment that only you can do, since I do not have (and won't have) the knowledge to do.

If things remain as they are now, I would guess there will only be useful contributions by people who have the time to become and stay up-to-date nixpkgs contributors.

I won't ever be one of those. But I still have something I can contribute, which is not and won't be on a nixpkgs developer level: but it's still work that the core team does not have to do, because I can do it. And I would bet that there are hundreds or even thousands more like me. That is a resource not worth wasting IMHO
