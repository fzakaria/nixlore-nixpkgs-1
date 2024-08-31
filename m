From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: pin to Python 3.11
Date: Sat, 31 Aug 2024 02:56:37 +0000
Message-ID: <328990.c2322742016@nixpkgs.nixlore.dev>
In-Reply-To: <328990@nixpkgs.nixlore.dev>
References: <328990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328990#issuecomment-2322742016
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 can you confirm if  issue is still present on master ? ( uses python 3.12, builds and seems to run )

```

nix-build -A mavproxy
these 6 paths will be fetched (79.67 MiB download, 593.25 MiB unpacked):
  /nix/store/04p6v4cxml1qqg29f7cdz0s4f6hllj8q-MAVProxy-1.8.70
  /nix/store/v6bmjp8dbzlv4897m1bs42p2pbyp1p96-opencv-4.9.0
  /nix/store/1vyv6vjzhlpf82bag2g3j3ksimck4gwf-python3.12-pymavlink-2.4.41
  /nix/store/x82gp2a1al09hhl0fs0zf700kc4ff639-python3.12-wxpython-4.2.1

```

builds on master,  and  `./result/bin/MAVExplorer.py`

![image](https://github.com/user-attachments/assets/83a8b852-d225-43aa-9b4d-2cbefb9ba2f4)
