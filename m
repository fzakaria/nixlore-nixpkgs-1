From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch: pytorch uses unsupported versions of cuDNN
Date: Mon, 18 Mar 2024 17:55:20 +0000
Message-ID: <294111.c2004579441@nixpkgs.nixlore.dev>
In-Reply-To: <294111@nixpkgs.nixlore.dev>
References: <294111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294111#issuecomment-2004579441
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ie, they must be dispatching kernels based on some aspect of the chip... perhaps we could modify this behavior with some kind of flag
