From: "josvazg" <josvazg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lima not supporting vz in Mac - works when compiled manually
Date: Sat, 19 Oct 2024 07:48:28 +0000
Message-ID: <346006.c2423659802@nixpkgs.nixlore.dev>
In-Reply-To: <346006@nixpkgs.nixlore.dev>
References: <346006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346006#issuecomment-2423659802
X-GitHub-Login: josvazg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i happened to stumble across this while looking for something completely unrelated, but i've been using Lima from nixpkgs with `vz` VMs just fine for the past week :)

how? Just installed it again and it is on version 0.22.0, and I still get the same error:
```shell
FATA[0000] vm driver 'vz' needs macOS 13 or later (Hint: try recompiling Lima if you are seeing this error on macOS 13)
```

Anything special to do to get it working?
