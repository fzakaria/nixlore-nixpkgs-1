From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot remount /etc while rebuilding with `etc.overlay` enabled
Date: Fri, 23 Aug 2024 18:06:33 +0000
Message-ID: <303262.c2307569733@nixpkgs.nixlore.dev>
In-Reply-To: <303262@nixpkgs.nixlore.dev>
References: <303262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303262#issuecomment-2307569733
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur I don't think there will be any logs if the kernel returns -EBUSY on the mount syscall. I think mount only prints this for filesystems that have custom error logs.
