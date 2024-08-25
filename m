From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keras package no longer imports in python environment
Date: Sun, 25 Aug 2024 16:14:09 +0000
Message-ID: <314235.c2308910528@nixpkgs.nixlore.dev>
In-Reply-To: <314235@nixpkgs.nixlore.dev>
References: <314235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314235#issuecomment-2308910528
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'd like to add that you can call keras as standalone package. Just remove `tensorflow.` prefix, and `keras.api` or `keras.models..` would work fine.

Even I wonder why it is not linked in `tensorflow` package calls
