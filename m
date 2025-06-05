From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.1.8 -> 7.1.10
Date: Thu, 05 Jun 2025 11:34:11 +0000
Message-ID: <414106.c2943827334@nixpkgs.nixlore.dev>
In-Reply-To: <414106@nixpkgs.nixlore.dev>
References: <414106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414106#issuecomment-2943827334
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be because I also have virtualisation.libvirtd.enable = true;? Are these two options supposed to be mutually exclusive?

Yes, this doesn't seem like a good combination. If KVM is loaded before the vbox kmods, I don't expect them to work.
