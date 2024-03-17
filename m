From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: init at 12.1
Date: Sun, 17 Mar 2024 20:01:06 +0000
Message-ID: <293326.r1941576796@nixpkgs.nixlore.dev>
In-Reply-To: <293326@nixpkgs.nixlore.dev>
References: <293326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293326#pullrequestreview-1941576796
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running the program, but it just crashes:
```
$ nix run github:FabianRig/nixpkgs/init-technitium-dns-server#technitium-dns-server
System.IO.IOException: Read-only file system : '/nix/store/jlq0ql2gn7ll262jn9n32vaj940m7m9f-technitium-dns-server-12.1/share/technitium-dns-server-12.1/config'
   at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode)
   at System.IO.Directory.CreateDirectory(String path)
   at DnsServerCore.DnsWebService..ctor(String configFolder, Uri updateCheckUri, Uri appStoreUri) in Z:\Technitium\Projects\DnsServer\DnsServerCore\DnsWebService.cs:line 133
   at DnsServerApp.Program.Main(String[] args) in Z:\Technitium\Projects\DnsServer\DnsServerApp\Program.cs:line 54

Technitium DNS Server is stopping...
Technitium DNS Server was stopped successfully.
```
How do you run it?

Also, the share folder seems to contain several unnecessary Files like `DnsServerApp.exe` or `run.sh`.
