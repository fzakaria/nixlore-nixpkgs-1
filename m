From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware - rt8129 - error -ENODEV: unknown chip XID 688, contact r8169 maintainers (see MAINTAINERS file)
Date: Fri, 25 Oct 2024 18:01:16 +0000
Message-ID: <350679.c2438464509@nixpkgs.nixlore.dev>
In-Reply-To: <350679@nixpkgs.nixlore.dev>
References: <350679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350679#issuecomment-2438464509
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the RTL8125D isn't supported by the kernel yet: https://lore.kernel.org/netdev/CAHJ97wTDiqgOHfLJc3pEjz=ZwpWP4LJV7sxUfYxQmkryi-rv0A@mail.gmail.com/t/
