From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.incus (Version 6.1) -- Stopped virtual machines show 'ERROR'
Date: Fri, 17 May 2024 01:54:59 +0000
Message-ID: <311525.c2116488253@nixpkgs.nixlore.dev>
In-Reply-To: <311525@nixpkgs.nixlore.dev>
References: <311525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311525#issuecomment-2116488253
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for checking upstream. Is this problematic enough that it needs to be patched or can it it wait for 6.2?

Of course it's just my opinion, but I think it is problematic enough that it's best not to distribute 6.1 in its current state. It's not just an issue of displaying "ERROR" instead of "STOPPED", as it breaks any settings in the UI to be done on a stopped machine, so for example, you can't change the allocated RAM on a VM from the UI anymore. I think either distributing 6.0 as pkgs.incus until 6.2 comes out or patching it would be the right thing to do. I think it will not be so long until 6.2 is released.

On the other hand, since the default is LTS and pkgs.incus is not the only choice, it may be not as big of a deal as it would be otherwise.
