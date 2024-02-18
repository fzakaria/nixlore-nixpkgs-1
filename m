From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sun, 18 Feb 2024 09:19:31 +0000
Message-ID: <287399.c1951040209@nixpkgs.nixlore.dev>
In-Reply-To: <287399@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#issuecomment-1951040209
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the changes in here only make sense with respect to #289701. 

P.S. I've set up a test VM, but have yet to figure out how to perform PCIe passthrough in order to *fully* test the behavior of the mouse on the VM. I've been able to observe the configuration getting created in the right location though.
