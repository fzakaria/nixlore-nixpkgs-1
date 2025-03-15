From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnu-efi: 3.0.18 -> 4.0.0, adopt, modernise; gnu-efi_3: init at 3.0.19
Date: Sat, 15 Mar 2025 17:50:48 +0000
Message-ID: <388761.c2726857227@nixpkgs.nixlore.dev>
In-Reply-To: <388761@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761#issuecomment-2726857227
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![IMG_20250315_231323](https://github.com/user-attachments/assets/7ec3e562-8b1d-4606-abea-d50e3339be5f)

Installed refind using refind-install script.

I was hit with a "Signature validation failed" error even though I made sure to manually sign the refind bootloader EFI using sbctl. After an hour of trying over and over again, it didn't work. So I resorted to disabling secure boot and reinstalled refind.

So nothing actually shows up in the boot menu as you can see, only the banner image (which I set previously) shows up.

Definitely broke something on x64-linux.
