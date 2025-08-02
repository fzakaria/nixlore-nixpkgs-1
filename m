From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Sat, 02 Aug 2025 21:04:14 +0000
Message-ID: <413932.c3146723461@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-3146723461
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So had several days of hibernate working perfectly. With wifi disabled.

Makes me think the solution here might help: https://community.frame.work/t/troubleshooting-hibernate-amd-ryzen-7040/60876/9

Today it hibernate crashed again. Remote ping worked fine, but ssh sessions hanged after authentication.

The only difference was today there was a USB hard disk connected (but not mounted). So I probably need to remember to unplug any USB accessories. Seems very fragile :-(
