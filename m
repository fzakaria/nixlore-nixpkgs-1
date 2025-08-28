From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add HIP RT for using Blender smoother
Date: Thu, 28 Aug 2025 10:07:43 +0000
Message-ID: <407646.c3232847070@nixpkgs.nixlore.dev>
In-Reply-To: <407646@nixpkgs.nixlore.dev>
References: <407646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407646#issuecomment-3232847070
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can this be closed now that hiprt is merged?
> 
> hiprt is merged in unstable but the result is not as excepted. It's still choppy in use

Only the hiprt library is merged on unstable. I tested that with the hiprt example projects. So the library is working as far as I know.
We still need to patch blender to use the library. I think even the hiprt button is grayed out on the settings window.
