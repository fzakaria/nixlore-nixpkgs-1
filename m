From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia container toolkit does not work on Docker but works in Podman
Date: Thu, 05 Sep 2024 11:45:30 +0000
Message-ID: <337873.c2331310148@nixpkgs.nixlore.dev>
In-Reply-To: <337873@nixpkgs.nixlore.dev>
References: <337873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337873#issuecomment-2331310148
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the exact same problem. wasn't able to get nvidia docker working with just `hardware.nvidia-container-toolkit.enable = true;` on unstable. and it was working before.
