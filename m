From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp service failure on hardened kernel
Date: Tue, 16 Jul 2024 16:24:07 +0000
Message-ID: <327382.c2231344816@nixpkgs.nixlore.dev>
In-Reply-To: <327382@nixpkgs.nixlore.dev>
References: <327382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327382#issuecomment-2231344816
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I can't check 6.9 because I'm on zfs. With 6.8 hardened the error is still there.
> > 
> > 
> > so. after some tests we came to a suggestion that this is hardened kernel issue: ![image](https://private-user-images.githubusercontent.com/117505144/349106362-22f4c3e8-aae4-4e39-a40a-6097d09f09cc.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjExNDY1MjIsIm5iZiI6MTcyMTE0NjIyMiwicGF0aCI6Ii8xMTc1MDUxNDQvMzQ5MTA2MzYyLTIyZjRjM2U4LWFhZTQtNGUzOS1hNDBhLTYwOTdkMDlmMDljYy5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjQwNzE2JTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI0MDcxNlQxNjEwMjJaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT1iYjQwMDY4YjJlNTcyY2IxMDc4NWQwMzBjZTNlMDZhZTAwNmM4Yzg5MDMzNjRiZDEzY2UyZDNjMjNkOTNkZGNjJlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCZhY3Rvcl9pZD0wJmtleV9pZD0wJnJlcG9faWQ9MCJ9.b3Egw8pF0WH9YZBwxWEmLbNZciWPt0H6vTKVeCnBp7g) i've and Luis tested it out. on `cachyos-6.9.9` on my end nothing gone wrong, benchmark done and done well. as @JohnRTitor suggested - you can try `linux-cachyos` from chaotic-nyx flake, but not hardened one. :D
> 
> That's not it. On nixos I have `CONFIG_BPF_SYSCALL=y` in `/proc/config.gz` with `linuxPackages_6_8_hardened`.

'k!
