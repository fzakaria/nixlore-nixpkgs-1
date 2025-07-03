From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: Many desktop entries for Krita & Okular
Date: Thu, 03 Jul 2025 20:32:26 +0000
Message-ID: <421790.c3033551409@nixpkgs.nixlore.dev>
In-Reply-To: <421790@nixpkgs.nixlore.dev>
References: <421790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421790#issuecomment-3033551409
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce this however (but I don't get it with dolphin):

![Image](https://github.com/user-attachments/assets/accf4f7d-9f91-470d-965c-1f0f89318a27)

Also happens with zathura, thunderbird, discover, hell even wine's wordpad. It's common to have multiple desktop files for the same thing. Krita does it so that it can associate itself with multiple filetypes. This might just be a problem with nautilus.
