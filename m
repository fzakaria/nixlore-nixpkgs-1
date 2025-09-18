From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: amdgpu-proprietary
Date: Thu, 18 Sep 2025 18:26:10 +0000
Message-ID: <296585.c3309004241@nixpkgs.nixlore.dev>
In-Reply-To: <296585@nixpkgs.nixlore.dev>
References: <296585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296585#issuecomment-3309004241
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I am a bit more comfortable with packaging with Nix in general:

I should add that my initial interest has been faded. There hasn't been any benefit to using the pro (proprietary) drivers on a normal consumer GPU system. It used to be, but not anymore.

And also that AMD decided to ditch its amdvlk (open source driver) in favor of radv from Mesa.[^1]

[^1]: https://github.com/GPUOpen-Drivers/AMDVLK/discussions/416
