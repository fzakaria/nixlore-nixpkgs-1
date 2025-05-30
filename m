From: "generic-internet-user" <generic-internet-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: can't open trash:///
Date: Fri, 30 May 2025 12:24:50 +0000
Message-ID: <412131.c2922258566@nixpkgs.nixlore.dev>
In-Reply-To: <412131@nixpkgs.nixlore.dev>
References: <412131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412131#issuecomment-2922258566
X-GitHub-Login: generic-internet-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joegilkes will definitely do as soon as possible, but currently preoccupied with temporarily switching my DM to GDM to verify that it does indeed work there as described above (1st login borked, fine afterwards)

>ssh into affected machine from another machine

Knew that I had sshd enabled on all my home machines for a reason... also all of my NixOS hosts are affected, I believe, except for the one I barely use and maybe haven't even updated but will indeed check with that right now

---

Update: switched to the branch I made for xfce+gdm and it worked there first try (but I do not want to be on gdm permanently because certain things _cough_ fast user switching _cough_ do not work under it when used with xfce but do with sddm), haven't rebooted yet.

Update 2: dbus log [here](https://0x0.st/83g8.txt)
