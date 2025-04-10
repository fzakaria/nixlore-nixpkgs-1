From: "anadon" <anadon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson-escpr2: `File "/nix/store/...-cups-progs/lib/cups/filter/epson-escpr-wrapper2" not available: No such file or directory`
Date: Thu, 10 Apr 2025 18:45:05 +0000
Message-ID: <394969.c2794830750@nixpkgs.nixlore.dev>
In-Reply-To: <394969@nixpkgs.nixlore.dev>
References: <394969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394969#issuecomment-2794830750
X-GitHub-Login: anadon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shawn8901 I'm so sorry for not being prompt on this!  OK, here's what you were asking for.

```bash
[anadon@puttimon:~]$ sudo find /nix/store/ -name 'epson-escpr-wrapper2' 
/nix/store/cjkp6s6rdxia1zzarfrjvcwqys6s8fs4-epson-inkjet-printer-escpr2-1.2.28/lib/cups/filter/epson-escpr-wrapper2
/nix/store/vg3940wyjjp681wwyi66kjr8kwvqlcsk-system-path/lib/cups/filter/epson-escpr-wrapper2

[anadon@puttimon:~]$ diff /nix/store/cjkp6s6rdxia1zzarfrjvcwqys6s8fs4-epson-inkjet-printer-escpr2-1.2.28/lib/cups/filter/epson-escpr-wrapper2 /nix/store/vg3940wyjjp681wwyi66kjr8kwvqlcsk-system-path/lib/cups/filter/epson-escpr-wrapper2 
```
