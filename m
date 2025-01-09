From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [osu-lazer-bin] File picker can't access any files or home directories
Date: Thu, 09 Jan 2025 21:26:17 +0000
Message-ID: <372467.c2581277087@nixpkgs.nixlore.dev>
In-Reply-To: <372467@nixpkgs.nixlore.dev>
References: <372467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372467#issuecomment-2581277087
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a permission issue to me. I've tested this (with my flake) and it seems to work for mp3s but not flacs.
![image](https://github.com/user-attachments/assets/40242721-b8f7-4e14-97b1-17c917935ce8)

EDIT: The fact that most folders show up empty is because you're selecting folders with no mp3s inside.
