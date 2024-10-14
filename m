From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vmware-workstation: 17.5.2 -> 17.6.1
Date: Mon, 14 Oct 2024 00:13:01 +0000
Message-ID: <343028.c2409437670@nixpkgs.nixlore.dev>
In-Reply-To: <343028@nixpkgs.nixlore.dev>
References: <343028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343028#issuecomment-2409437670
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[17.6.1](https://docs.vmware.com/en/VMware-Workstation-Pro/17.6.1/rn/vmware-workstation-1761-pro-release-notes/index.html) has been released a few days ago, so might aswell update to it directly. There's a host-modules fork here https://github.com/mkubecek/vmware-host-modules/pull/288, and I can confirm it works (on 6.11 kernel).

@vifino Do the preinstalled guest tools isos work for you? For me vmware says it can't find them (testing with windows11-x64):
![image](https://github.com/user-attachments/assets/ec6f0b8a-e0e3-4948-aa19-9226843ee620)
If vmware can auto download them anyway, maybe we should just drop the `enableGuestTools` option to reduce complexity?
