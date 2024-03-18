From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch: pytorch uses unsupported versions of cuDNN
Date: Mon, 18 Mar 2024 17:54:31 +0000
Message-ID: <294111.c2004577918@nixpkgs.nixlore.dev>
In-Reply-To: <294111@nixpkgs.nixlore.dev>
References: <294111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294111#issuecomment-2004577918
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't happen on other GPUs.

Ah this is unfortunate... h100's are so hard to come by these days. I wonder if there's a way we could trigger pytorch to reproduce on a different chip?
