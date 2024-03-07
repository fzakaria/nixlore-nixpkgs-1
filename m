From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Thu, 07 Mar 2024 11:15:21 +0000
Message-ID: <292873.c1983291073@nixpkgs.nixlore.dev>
In-Reply-To: <292873@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#issuecomment-1983291073
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, little searching I found this https://github.com/NixOS/nixpkgs/pull/140325 for reference on how to mark the package as broken which I think points to it being a boolean flag in the meta object.

I don't have hardware to test linux-aarch64, but I will soon as that's what I'd like to try and run this on at work.
