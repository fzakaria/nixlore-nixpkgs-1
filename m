From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Thu, 28 Nov 2024 03:17:45 +0000
Message-ID: <350069.c2505186298@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2505186298
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ended up getting cudaSupport enabled. Wivrn builds with it, but it never finishes building onnxruntime or opencv. Everytime I rebuild they almost finish building but then the build fails saying it was cancelled by the user. I don't know whether or not this is an issue with this package or not. I've tried to build both this PR and the current version in nixpkgs, both fail the same way

🤔 .. Really odd, I just tested it on my system and it didn't fail. But I am seeing in the logs while watching the systemd serivce it is saying NVENC support isn't enabled, even though I do indeed have NVENC enabled via `cudaSupport`. Will update when I get Beat Saber up and going to see if I get anything else crazy

Quick edit: Also really odd too in the GUI, when I restart it, it actually has NVENC greyed out as an option
