From: "sss-create" <sss-create@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JACK applications can no longer connect to pipewire with JACK support
Date: Thu, 16 May 2024 08:31:41 +0000
Message-ID: <265128.c2114480441@nixpkgs.nixlore.dev>
In-Reply-To: <265128@nixpkgs.nixlore.dev>
References: <265128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265128#issuecomment-2114480441
X-GitHub-Login: sss-create
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the pipewire package source it seems that `pw-jack` somehow aliases to `$jack`? Using `$jack reaper` does indeed start Reaper but ultimately fails to create a client.

`Cannot connect to server socket err = No such file or direct
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done fo
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done fo
error creating client`
