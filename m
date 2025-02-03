From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lmstudio: 0.3.6 -> 0.3.7
Date: Mon, 03 Feb 2025 15:55:09 +0000
Message-ID: <375373.c2631400764@nixpkgs.nixlore.dev>
In-Reply-To: <375373@nixpkgs.nixlore.dev>
References: <375373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375373#issuecomment-2631400764
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.3.9 revision 6 is still broken on macOS: 
![image](https://github.com/user-attachments/assets/f6978867-8b0a-4e93-a446-74dd37cac958)

I'm kinda open to just marking it as broken on macOS. Don't know the exact process in nixpkgs for that, but I think, it may be reasonable to at least provide NixOS package consumers with the most recent version of the package.
