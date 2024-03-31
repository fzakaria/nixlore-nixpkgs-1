From: "tonyd33" <tonyd33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Hyper-V fixes, and Enhanced Guest support option
Date: Sun, 31 Mar 2024 20:37:32 +0000
Message-ID: <300418.c2028898872@nixpkgs.nixlore.dev>
In-Reply-To: <300418@nixpkgs.nixlore.dev>
References: <300418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300418#issuecomment-2028898872
X-GitHub-Login: tonyd33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this with GNOME, but it seems like it requires that pipewire is enabled, which conflicts with [the assertion](https://github.com/NixOS/nixpkgs/pull/300418/files#diff-349adf91977e07b2f9fb517755bf1dc4efa9c8df99eae925fbc49ec8e9e05538R71) to enable pulseaudio instead. Maybe we should remove the assertion or add a way to switch between pulseaudio and pipewire.

![image](https://github.com/NixOS/nixpkgs/assets/22553678/a2ab6b5e-ac2b-49c5-ad11-e4c5095a61ee)
![image](https://github.com/NixOS/nixpkgs/assets/22553678/867da899-fbae-48a2-804a-957aef8f0a22)

Even after removing the assertion, I still have trouble connecting on GNOME. I get this warning immediately after trying to connect:
![image](https://github.com/NixOS/nixpkgs/assets/22553678/76af5d85-88e5-4f2c-81cf-bce28c21c109)

**Edit:** This seems to be a general GNOME RDP issue or a possible misconfiguration on my part.
