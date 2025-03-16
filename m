From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnu-efi: 3.0.18 -> 4.0.0, adopt, modernise; gnu-efi_3: init at 3.0.19
Date: Sun, 16 Mar 2025 11:36:16 +0000
Message-ID: <388761.c2727348098@nixpkgs.nixlore.dev>
In-Reply-To: <388761@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761#issuecomment-2727348098
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is `ipxe` on aarch64-linux broken on master too or is that a regression in this PR? If it's caused by this PR we can make it use `gnu-efi_3` too.

oops, I merged it too fast :)

![image](https://github.com/user-attachments/assets/46aa6953-79da-407e-b327-d5777eac6265)

I think pinning should be the best option to fix the build.
