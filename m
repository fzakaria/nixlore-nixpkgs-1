From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: does not work with datacenter driver
Date: Tue, 08 Apr 2025 13:58:19 +0000
Message-ID: <397065.c2786535843@nixpkgs.nixlore.dev>
In-Reply-To: <397065@nixpkgs.nixlore.dev>
References: <397065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397065#issuecomment-2786535843
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intersting, there is an empty file:

```
$ ls -lh /var/run/cdi/nvidia-container-toolkit.json 
-rw-r--r-- 1 root root 0 Apr  8 13:56 /var/run/cdi/nvidia-container-toolkit.json
```

how can I regenerate it?

I am generating a qcow2 image to run on OVH.
