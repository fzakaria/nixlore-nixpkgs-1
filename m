From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpt4all: GPU not detected
Date: Sat, 03 Jan 2026 21:01:27 +0000
Message-ID: <298997.c3707353890@nixpkgs.nixlore.dev>
In-Reply-To: <298997@nixpkgs.nixlore.dev>
References: <298997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298997#issuecomment-3707353890
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it worked at some point with AMD GPU and Rocm. How is the status right now?

In version 3.6.1 from Flatpak i'm also not able to select GPU as device. I now have an Nvidia RTX 4070 and CUDA.
The latest version is 3.10 and the GPU is selectable.

https://github.com/user-attachments/assets/5c0994c7-2e5a-4ccb-a36d-d2112e49f280

I was able to load the model and generate a response with CUDA.

I tried to run the NixOS package on Stable, but it is broken.
