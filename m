From: "Skarlett" <Skarlett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: /run/opengl-driver/lib/gbm/dri_gbm.so not available
Date: Sat, 22 Feb 2025 03:08:40 +0000
Message-ID: <368379.c2675974167@nixpkgs.nixlore.dev>
In-Reply-To: <368379@nixpkgs.nixlore.dev>
References: <368379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368379#issuecomment-2675974167
X-GitHub-Login: Skarlett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Either, don't use any unstable packages, or just move to unstable completely.
> 
> That's the kind of situation that makes me want to abandon NixOS. I am already moving as much as possible to Flatpak.

There maybe a misunderstanding. 

In this case JohnRTitor is correct that I am using unstable with stable mixed in, and also packaging my own source code along side of it. I hadn't realized until I thought about how my system was deployed, and the env I was working on.

The opengl/mesa-loader is controlled at the operating system level, where programs dynamically link into it to run graphical applications.
(flatpak will behave the same way).

Perhaps you find their answer distasteful, but it is objectively correct.

Feel free to reach out with anymore questions, or misunderstandings.
@lucasew
