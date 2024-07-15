From: "forwardslashh" <forwardslashh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gui not loading properly
Date: Mon, 15 Jul 2024 09:54:38 +0000
Message-ID: <327325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327325
X-GitHub-Login: forwardslashh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running NixOS 24.05 with Gnome Xorg 46 on a Gtx770 using the 470 drivers. 

I've recently encountered this issue where half the UI elements don't load properly, mostly in apps that run on Gnome like settings, nautilus and others. I don't know what causes it but when I switch to Wayland it seems to use the CPU's integrated graphics and it looks all stretched out. 

This is really annoying since oftentimes when errors occur even during the simplest things like copying files, I legitimately can't see what I'm clicking. 

Pictures below. Any help would be appreciated
![IMG-20240715-WA0150.jpg](https://github.com/user-attachments/assets/602934cb-17af-44db-8ea2-44f3c61b767c)

![IMG-20240715-WA0149.jpg](https://github.com/user-attachments/assets/6dc0a65e-5978-4799-8691-fe40fbf678ca)

![IMG-20240715-WA0148.jpg](https://github.com/user-attachments/assets/6e5d7447-d884-4d0f-9455-94bec60cee4a)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327325
