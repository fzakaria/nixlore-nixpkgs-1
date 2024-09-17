From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seabios: build non-CSM version for use by incus, lxd, etc?
Date: Tue, 17 Sep 2024 22:05:10 +0000
Message-ID: <342650.c2357016653@nixpkgs.nixlore.dev>
In-Reply-To: <342650@nixpkgs.nixlore.dev>
References: <342650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342650#issuecomment-2357016653
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I should have explained the use case. I'm migrating incus VMs from a non-NixOS environment to incus under NixOS, and some of them don't have UEFI support. For the moment I've used some hacks to override the firmware search path, but if we could build a non-CSM version of seabios we could add it to the incus module (maybe as an option, but seabios is tiny and shouldn't have a runtime closure as it's self-contained, so making it optional might be overkill.)
