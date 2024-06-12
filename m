From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.137.6 -> 0.138.6
Date: Wed, 12 Jun 2024 14:44:50 +0000
Message-ID: <319336.c2163214062@nixpkgs.nixlore.dev>
In-Reply-To: <319336@nixpkgs.nixlore.dev>
References: <319336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319336#issuecomment-2163214062
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are several issues with the current upstream desktop file generation: [zed-industries/zed#12707](https://github.com/zed-industries/zed/issues/12707)

Ok. But this does not look like regression from what we currently have:

This is what the old file was:

```
[Desktop Entry]
Version=1.0
Type=Application
Name=Zed
GenericName=Text Editor
Comment=A high-performance, multiplayer code editor.
TryExec=zed
StartupNotify=true
Exec=zed
Icon=zed
Categories=TextEditor;Development;IDE;
Keywords=zed;
MimeType=text/plain;inode/directory;
```

And the new zed desktop file seems to be the same

```
 [Desktop Entry]
 Version=1.0
 Type=Application
 Name=Zed
 GenericName=Text Editor
 Comment=A high-performance, multiplayer code editor.
 TryExec=zed
 StartupNotify=true
 Exec=zed 
 Icon=zed
 Categories=Utility;TextEditor;Development;IDE;
 Keywords=zed;
 MimeType=text/plain;inode/directory;
```

I would like to limit the scope on updating zed and not fixing upstream bugs.
