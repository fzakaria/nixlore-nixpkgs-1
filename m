From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aporia: init at 0-unstable-2024-06-01
Date: Tue, 18 Mar 2025 11:52:46 +0000
Message-ID: <316347.c2732940401@nixpkgs.nixlore.dev>
In-Reply-To: <316347@nixpkgs.nixlore.dev>
References: <316347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316347#issuecomment-2732940401
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acuteaangle Hi, thanks for having a look into this pr :smile: 

> *You mention that you can’t get icewm to start, I assume aporia itself successfully builds?*

Aporia does indeeded successfully builds. I've written 2 nixos wm to test the login into a x11 and a wayland session (using qtile, the description of the pr is a bit out of date)

The wayland session is working pretty much flawlessly, but the xorg is the one causing me trouble

You can run it the following command, to avoid breaking your system :sweat_smile: 
```
nix-build -A nixosTests.aporia.x11
```

The only logs i have comes from the vm test screenshot:

![image](https://github.com/user-attachments/assets/ab687711-bb78-40e0-8226-4c6f93f9df03)
