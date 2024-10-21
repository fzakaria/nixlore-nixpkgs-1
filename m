From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.triton` build failure on x86_64-linux as of `13bb3040`
Date: Mon, 21 Oct 2024 14:52:32 +0000
Message-ID: <350117.c2426918848@nixpkgs.nixlore.dev>
In-Reply-To: <350117@nixpkgs.nixlore.dev>
References: <350117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350117#issuecomment-2426918848
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah this error is the cause of it. @SomeoneSerge do you know how we can fix it? I think this error is very weired.

Did you manage to reproduce it?
Patching the executable search paths hard-coded upstream was part of the work we've done in the PR, this shouldn't have been an issue on master, nor did I manage to reproduce on master. I haven't tried the referenced commit id though
