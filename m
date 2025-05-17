From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 58 -> 62
Date: Sat, 17 May 2025 19:49:38 +0000
Message-ID: <402428.r2848384173@nixpkgs.nixlore.dev>
In-Reply-To: <402428@nixpkgs.nixlore.dev>
References: <402428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402428#pullrequestreview-2848384173
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After switching my NixOS system to this PR, but using `nixos-unstable-small` (e067fb89ac3e59f993f257c799318132f1492f01) as the base branch, I was able to load the extension in version 62.

https://github.com/user-attachments/assets/9954e3ea-c76f-4106-ac57-b2b7d0d58866

I can't remember if this happened in previous versions, but dark mode is not working in the settings screen.

https://github.com/user-attachments/assets/520cf2d7-58ad-47e7-88a0-987b08bcebc7

Furthermore, I confirm that I was able to connect to my phone. KDE Connect features are working as intended.

https://github.com/user-attachments/assets/a413b9bb-1d99-4736-808a-5d6dd9b6bd20

Reviewed-by: limwa <limwa@users.noreply.github.com>
