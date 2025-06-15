From: "pen-siv" <pen-siv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Sun, 15 Jun 2025 22:31:04 +0000
Message-ID: <393113.c2974725680@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-2974725680
X-GitHub-Login: pen-siv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am noticing the same issue as the OP, but would also like to add that I am also getting a popup telling me that the Fundamental plugins are not installed. I can confirm that the ~/.local/share/Rack2/plugins-lin-x64 folder is empty as well. This is on a new install of NixOS 25.05 (also tried unstable) on a new laptop.

![Image](https://github.com/user-attachments/assets/c51000c8-d9cb-460c-9390-168b1e6e854a)

(I get this issue with the proposed 2.6.3/2.6.4 package, as well, but the actual popups are missing their text)
