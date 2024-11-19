From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use pbkdf2 in luksFormat example in manual
Date: Tue, 19 Nov 2024 05:12:52 +0000
Message-ID: <324753.c2484724503@nixpkgs.nixlore.dev>
In-Reply-To: <324753@nixpkgs.nixlore.dev>
References: <324753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324753#issuecomment-2484724503
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjamaan The only thing the manual says about a setup like that is this:

> Should grub be used as bootloader, and /boot is located on an encrypted partition, it is necessary to add the following grub option:

  ```
  {
    boot.loader.grub.enableCryptodisk = true;
  }
  ```

Note that the manual never instructs you to encrypt `/boot`. Because it's not a recommended setup.
