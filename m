From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.toPythonApplication: should "remove" propagatedBuildInputs
Date: Wed, 11 Dec 2024 18:05:29 +0000
Message-ID: <302376.c2536726860@nixpkgs.nixlore.dev>
In-Reply-To: <302376@nixpkgs.nixlore.dev>
References: <302376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302376#issuecomment-2536726860
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SomeoneSerge, I'm currently running into this pollution problem a lot while packaging Python applications for internal use.
Do you have any recommendations on how to avoid the leaking now that https://github.com/NixOS/nixpkgs/pull/271597 is in?

I saw your proposed temporary solutions and unfortunately I don't have a deep enough grasp of the mechanics to know how to apply either of those solutions to my builds.
