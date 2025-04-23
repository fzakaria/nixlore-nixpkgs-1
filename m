From: "ShellAlbert" <ShellAlbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-workstation: network not working due to vmnet module failing to load
Date: Wed, 23 Apr 2025 05:41:03 +0000
Message-ID: <398956.c2823123366@nixpkgs.nixlore.dev>
In-Reply-To: <398956@nixpkgs.nixlore.dev>
References: <398956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398956#issuecomment-2823123366
X-GitHub-Login: ShellAlbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got trapped in this problem also.  
My environment is Manjaro Linux, with kernel 6.12.21-4. 
vmware-modconfig --console --install-all  timeout

vmware.service : start operation timed out. Terminating.
vmware.service: Failed with result timeout.
Failed to start vmware host virtualization and network services for Workstation. 

It seems the latest vmware host modules do not fit the kernel > =6.12.
