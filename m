From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.taichi: init at 1.7.3
Date: Thu, 30 Jan 2025 12:13:24 +0000
Message-ID: <370780.c2624341696@nixpkgs.nixlore.dev>
In-Reply-To: <370780@nixpkgs.nixlore.dev>
References: <370780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370780#issuecomment-2624341696
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the taichi development has slowed down (not dead, yet?), and I will have to wait a bit longer on a response [to my issue](https://github.com/taichi-dev/taichi/issues/8622)... [source](https://github.com/taichi-dev/taichi/discussions/8506)

In the upcoming days, I am gonna comment out all the Vulkan and Cuda parts and make the package available for development using OpenGL. @lucasew would that be fine, or should I delete the not needed code and document my progress somewhere else? Maybe in this PR?
If I make any new progress regarding the package or someone else, the package can be updated in a new PR to add new functionality!
