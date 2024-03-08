From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.0.2 -> 17.5.1
Date: Fri, 08 Mar 2024 12:42:29 +0000
Message-ID: <267890.c1985627710@nixpkgs.nixlore.dev>
In-Reply-To: <267890@nixpkgs.nixlore.dev>
References: <267890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267890#issuecomment-1985627710
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see that you removed the virtual printer stuff, is it expected?

I am not the PR author, but I can say that it was declared end-of-life by VMware and was officially removed in the 17.5 release (see the [release notes](https://docs.vmware.com/en/VMware-Workstation-Pro/17.5/rn/vmware-workstation-175-pro-release-notes/index.html#Product%20Support%20Notices)). That’s why it disappears from the Nix packaging as well.
