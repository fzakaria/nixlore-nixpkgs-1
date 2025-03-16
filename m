From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnu-efi: 3.0.18 -> 4.0.0, adopt, modernise; gnu-efi_3: init at 3.0.19
Date: Sun, 16 Mar 2025 15:44:44 +0000
Message-ID: <388761.c2727508291@nixpkgs.nixlore.dev>
In-Reply-To: <388761@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761#issuecomment-2727508291
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not making ipxe use GNU-EFI 3 then, however I haven't tested the resulting binaries.

There could be an underlying ABI change, which could break it like refind. So I would advise on pinning it unless we are sure that it works (from testing).
