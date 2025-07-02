From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arduino-ide: program not starting
Date: Wed, 02 Jul 2025 09:14:43 +0000
Message-ID: <421018.c3027091862@nixpkgs.nixlore.dev>
In-Reply-To: <421018@nixpkgs.nixlore.dev>
References: <421018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421018#issuecomment-3027091862
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you give the kernel log? `sudo dmesg` Since the status code is 139, the error should be in there.
>
> nothing here :<
>
> ![Image](https://github.com/user-attachments/assets/cceecf31-9cf2-4088-b037-bd4a2c53fcc9)

I mean, dmesg without grep.
After the process exits with a segfault, the kernel will send a segfault message.
