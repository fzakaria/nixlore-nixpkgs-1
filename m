From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt - Failed to open file '/lib/modules/x.x.x/modules.alias'
Date: Thu, 08 Feb 2024 00:14:35 +0000
Message-ID: <285929.c1933153002@nixpkgs.nixlore.dev>
In-Reply-To: <285929@nixpkgs.nixlore.dev>
References: <285929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285929#issuecomment-1933153002
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue can also be reproduced with `virsh nodedev-detach`, so we don't need to create a VM for testing.

```console
# virsh nodedev-detach pci_0000_00_02_1 
error: Failed to detach device pci_0000_00_02_1
error: Failed to open file '/lib/modules/6.6.14/modules.alias': No such file or directory
```
