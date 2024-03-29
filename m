From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hebrew spell checker on gnome apps only
Date: Fri, 29 Mar 2024 08:04:16 +0000
Message-ID: <299924.c2026837486@nixpkgs.nixlore.dev>
In-Reply-To: <299924@nixpkgs.nixlore.dev>
References: <299924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299924#issuecomment-2026837486
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like linked to enchant because if I look at my .config/enchant folder I get
```
:~$ ls -al ~/.config/enchant/
total 8
drwx------   2 thatoo users 4096 24 mars  15:53 .
drwx------ 156 thatoo users 4096 29 mars  08:23 ..
-rw-rw-r--   1 thatoo users    0  4 août   2012 en.dic
-rw-rw-r--   1 thatoo users    0  4 août   2012 en.exc
-rw-rw-r--   1 thatoo users    0 27 sept.  2015 en_US.dic
-rw-rw-r--   1 thatoo users    0 27 sept.  2015 en_US.exc
-rw-rw-r--   1 thatoo users    0 15 mars   2012 fr.dic
-rw-rw-r--   1 thatoo users    0 15 mars   2012 fr.exc
-rw-r--r--   1 thatoo users    0 27 sept.  2015 fr_FR.dic
-rw-r--r--   1 thatoo users    0 27 sept.  2015 fr_FR.exc
-rw-rw-r--   1 thatoo users    0 20 févr.  2020 fr_MC.dic
-rw-rw-r--   1 thatoo users    0 20 févr.  2020 fr_MC.exc
-rw-r--r--   1 thatoo users    0 24 mars  15:53 he.dic
-rw-r--r--   1 thatoo users    0 24 mars  15:53 he.exc
```
If I look at it for a new user, there is no .config/enchant folder but if I open Text editor and do a spell check and then look again at it, then I get
```
~$ sudo ls -al /home/temp/.config/enchant/
total 8
drwx------  2 temp users 4096 29 mars  08:53 .
drwx------ 14 temp users 4096 29 mars  08:53 ..
-rw-r--r--  1 temp users    0 29 mars  08:53 he.dic
-rw-r--r--  1 temp users    0 29 mars  08:53 he.exc
```

Here is the doc to enchant I could find but it didn't really help me : https://man.archlinux.org/man/extra/enchant/enchant.5.en
as I could not find any enchant not enchant-lsmod-2 command...
