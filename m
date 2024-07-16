From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp service failure on hardened kernel
Date: Tue, 16 Jul 2024 13:41:29 +0000
Message-ID: <327382.c2230927001@nixpkgs.nixlore.dev>
In-Reply-To: <327382@nixpkgs.nixlore.dev>
References: <327382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327382#issuecomment-2230927001
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't check 6.9 because I'm on zfs. With 6.8 hardened the error is still there.

so. after some tests we came to a suggestion that this is hardened kernel issue: 
![image](https://github.com/user-attachments/assets/22f4c3e8-aae4-4e39-a40a-6097d09f09cc)
i've and Luis tested it out. on `cachyos-6.9.9` on my end nothing gone wrong, benchmark done and done well. as @JohnRTitor suggested - you can try `linux-cachyos` from chaotic-nyx flake, but not hardened one. :D
