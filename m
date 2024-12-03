From: "RafaelMoralesV" <RafaelMoralesV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd-fonts broken in gnome after the split
Date: Tue, 03 Dec 2024 00:43:51 +0000
Message-ID: <361264.c2513288981@nixpkgs.nixlore.dev>
In-Reply-To: <361264@nixpkgs.nixlore.dev>
References: <361264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361264#issuecomment-2513288981
X-GitHub-Login: RafaelMoralesV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

found some fonts broken for me too. Agave Nerd Font has the following message when trying to view them in gnome fonts:

![image](https://github.com/user-attachments/assets/262e205c-508c-498e-a020-fa9fe4943dab)

Also, they seem to appear twice? one of each works, the other one displays the above popup

![image](https://github.com/user-attachments/assets/0ba18af4-126b-4883-98f9-42fc65edcaac)

I was able to fix it using `fc-cache -r` on a terminal, though.
