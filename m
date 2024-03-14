From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krename - 'This program is not installed setuid root - "user" CIFS mounts not supported.'
Date: Thu, 14 Mar 2024 12:46:48 +0000
Message-ID: <295855.c1997379554@nixpkgs.nixlore.dev>
In-Reply-To: <295855@nixpkgs.nixlore.dev>
References: <295855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295855#issuecomment-1997379554
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Accessing a share (or any other file resource) is abstracted away by kio and has nothing to do with krename itself.

We are still building krename against kf5, so are you by chance running this in a plasma6 environment?

I am guessing that if you instead mount the shares via `/etc/fstab`, it would work as expected?
