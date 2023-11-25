From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix samba-tool
Date: Sat, 25 Nov 2023 19:38:00 +0000
Message-ID: <269643.c1826405885@nixpkgs.nixlore.dev>
In-Reply-To: <269643@nixpkgs.nixlore.dev>
References: <269643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269643#issuecomment-1826405885
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I still can't find the samba-tool utility in the bin folder:
```console
$ nix-build -A samba 
/nix/store/vamy4n0bsbwhbsxb09r6v4jvyjqsjh2l-samba-4.19.2
```
```console
$ ls -laFh /nix/store/vamy4n0bsbwhbsxb09r6v4jvyjqsjh2l-samba-4.19.2/bin
total 17M
dr-xr-xr-x 1 root root  782 janv.  1  1970 ./
dr-xr-xr-x 1 root root   34 janv.  1  1970 ../
-r-xr-xr-x 1 root root 116K janv.  1  1970 cifsdd*
-r-xr-xr-x 1 root root  45K janv.  1  1970 dbwrap_tool*
-r-xr-xr-x 1 root root  27K janv.  1  1970 dumpmscat*
-r-xr-xr-x 1 root root 552K janv.  1  1970 eventlogadm*
-r-xr-xr-x 1 root root 185K janv.  1  1970 gentest*
-r-xr-xr-x 1 root root 104K janv.  1  1970 locktest*
-r-xr-xr-x 1 root root 104K janv.  1  1970 masktest*
-r-xr-xr-x 1 root root 107K janv.  1  1970 mdsearch*
-r-xr-xr-x 1 root root  27K janv.  1  1970 mvxattr*
-r-xr-xr-x 1 root root  45K janv.  1  1970 ndrdump*
-r-xr-xr-x 1 root root 1,1M janv.  1  1970 net*
-r-xr-xr-x 1 root root 312K janv.  1  1970 nmbd*
-r-xr-xr-x 1 root root 185K janv.  1  1970 nmblookup*
-r-xr-xr-x 1 root root 107K janv.  1  1970 ntlm_auth*
-r-xr-xr-x 1 root root  36K janv.  1  1970 oLschema2ldif*
-r-xr-xr-x 1 root root  70K janv.  1  1970 pdbedit*
-r-xr-xr-x 1 root root  69K janv.  1  1970 profiles*
-r-xr-xr-x 1 root root  28K janv.  1  1970 regdiff*
-r-xr-xr-x 1 root root  28K janv.  1  1970 regpatch*
-r-xr-xr-x 1 root root  53K janv.  1  1970 regshell*
-r-xr-xr-x 1 root root  32K janv.  1  1970 regtree*
-r-xr-xr-x 1 root root 1,8M janv.  1  1970 rpcclient*
-r-xr-xr-x 1 root root 1,4K janv.  1  1970 samba-gpupdate*
-r-xr-xr-x 1 root root 6,6K janv.  1  1970 .samba-gpupdate-wrapped*
-r-xr-xr-x 1 root root 1,4K janv.  1  1970 samba-log-parser*
-r-xr-xr-x 1 root root  14K janv.  1  1970 .samba-log-parser-wrapped*
-r-xr-xr-x 1 root root 140K janv.  1  1970 samba-regedit*
-r-xr-xr-x 1 root root  57K janv.  1  1970 sharesec*
-r-xr-xr-x 1 root root  66K janv.  1  1970 smbcacls*
-r-xr-xr-x 1 root root 189K janv.  1  1970 smbclient*
-r-xr-xr-x 1 root root  90K janv.  1  1970 smbcontrol*
-r-xr-xr-x 1 root root  45K janv.  1  1970 smbcquotas*
-r-xr-xr-x 1 root root  96K janv.  1  1970 smbd*
-r-xr-xr-x 1 root root  49K janv.  1  1970 smbget*
-r-xr-xr-x 1 root root  62K janv.  1  1970 smbpasswd*
-r-xr-xr-x 1 root root  36K janv.  1  1970 smbspool*
-r-xr-xr-x 1 root root 130K janv.  1  1970 smbstatus*
-r-xr-xr-x 1 root root 4,7K janv.  1  1970 smbtar*
-r-xr-xr-x 1 root root 9,9M janv.  1  1970 smbtorture*
-r-xr-xr-x 1 root root  33K janv.  1  1970 smbtree*
-r-xr-xr-x 1 root root  58K janv.  1  1970 testparm*
-r-xr-xr-x 1 root root  69K janv.  1  1970 wbinfo*
-r-xr-xr-x 1 root root 918K janv.  1  1970 winbindd*
```
