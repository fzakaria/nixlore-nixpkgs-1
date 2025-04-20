From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3-image: add option to disable stb and modernize
Date: Sun, 20 Apr 2025 18:08:09 +0000
Message-ID: <400078.c2817278605@nixpkgs.nixlore.dev>
In-Reply-To: <400078@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078#issuecomment-2817278605
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ic. it's a bit difficult to get a grasp of what is considered good practice around nixpkgs. I will remove the `with` nonetheless since I'm currently the sole maintainer. If that changes in the future, I'll add it back.

I absolutely agree, and the relevant issue about that is https://github.com/NixOS/nixpkgs/issues/387072

Until that settles, the best we can do is try to imitate what everyone else does. Sorry, this is indeed confusing, you are doing well!
