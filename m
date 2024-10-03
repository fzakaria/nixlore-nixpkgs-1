From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Thu, 03 Oct 2024 19:03:38 +0000
Message-ID: <344875.c2392124366@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2392124366
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/gnome.section.md#settings-ssec-gnome-settings mentions it is looking for a gesttings.compiled file but I don't see that in the result directory. I wonder if a compilation step of some sort is getting missed.

```
~/result🔒 
❯ cd usr/share/glib-2.0/schemas/

share/glib-2.0/schemas🔒 took 5s 
❯ ls -lah
total 24K
dr-xr-xr-x. 1 root root  164 Dec 31  1969 .
dr-xr-xr-x. 1 root root   14 Dec 31  1969 ..
-r--r--r--. 2 root root  19K Dec 31  1969 com.amazon.workspacesclient.dcv.gschema.xml
-r--r--r--. 2 root root 2.5K Dec 31  1969 com.amazon.workspacesclient.gschema.xml
```
