From: "MichaelMcDonnell" <MichaelMcDonnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/installer/cd-dvd: UEFI boot doesn't work
Date: Fri, 28 Mar 2025 22:55:47 +0000
Message-ID: <393759.c2762782523@nixpkgs.nixlore.dev>
In-Reply-To: <393759@nixpkgs.nixlore.dev>
References: <393759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393759#issuecomment-2762782523
X-GitHub-Login: MichaelMcDonnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My Framework 13 AMD laptop had secure boot enable and the error message just said "boot failed". I've opened a feature request to change the error message to say that it was because of secure boot. See https://community.frame.work/t/improve-secure-boot-error-message/66790

I have also opened a feature request to improve the error message in the UEFI firmware that Gnome Boxes and `virt-manager` uses. See https://github.com/tianocore/edk2/issues/10901
