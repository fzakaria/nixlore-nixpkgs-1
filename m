From: "raddevus" <raddevus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Sidebar and copilot doesn't work
Date: Wed, 23 Oct 2024 18:35:33 +0000
Message-ID: <345125.c2433136657@nixpkgs.nixlore.dev>
In-Reply-To: <345125@nixpkgs.nixlore.dev>
References: <345125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345125#issuecomment-2433136657
X-GitHub-Login: raddevus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running latest version of MS Edge (Version 130.0.2849.52 (Official build) (64-bit)) on 
Debian GNU/Linux 12 (bookworm)
Gnome 43.9 on X11
When I click the Copilot button nothing happens.
But, if you opent the Browser-Essentials -- it'll open in the "sidebar"
now, click the Copilot button (upper right corner) and Browser Essentials disappears.
Found this odd setting that is related:

![image](https://github.com/user-attachments/assets/015566c7-450b-451f-8dbd-12dfeaccbaf7)

Originally that was set to [Off] but turning it still does not fix it.
However, if you now click the [+] (Plus button in the sidebar) you'll see a "Customize" panel.
Now, if you click the Copilot button while the Customize panel is displayed, then clicking the Copilot button will close the Customize panel.
The point is that clicking the Copilot button does indeed do something (fires some functionality), but not the right thing.
