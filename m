From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Sat, 29 Jun 2024 15:12:01 +0000
Message-ID: <320189.c2198227050@nixpkgs.nixlore.dev>
In-Reply-To: <320189@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#issuecomment-2198227050
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And… It just happened that I looked at the upstream repo, to figure out what the main scripts name was, also built and tried to check the build output…
> 
> 
> 
> There doesn't seem to be any mention of a runnable program in the repo, nor is one in the build output.
> 
> 
> 
> This seem to be a *library* not an *application*, please package this as a python module, **not** at the top-level!

Yes, this is a library. That's why I was confused about the request to move it under `by-name/` It's in the description. 😭
