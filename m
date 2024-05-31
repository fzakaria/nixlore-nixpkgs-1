From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 17.5.1 -> 17.5.2
Date: Fri, 31 May 2024 14:30:51 +0000
Message-ID: <315242.c2142370887@nixpkgs.nixlore.dev>
In-Reply-To: <315242@nixpkgs.nixlore.dev>
References: <315242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315242#issuecomment-2142370887
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason tools iso only work if i disable `enableInstaller` on my 23.11 system, otherwise it will fail with SSL error when trying to pull them off the internet. More information can probably be found in `/tmp/vmware-root` or `/tmp/vmware-user` dirs with logs.
