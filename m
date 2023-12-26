From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenovo-legion: fix desktop icons
Date: Tue, 26 Dec 2023 22:15:41 +0000
Message-ID: <275948.c1869797644@nixpkgs.nixlore.dev>
In-Reply-To: <275948@nixpkgs.nixlore.dev>
References: <275948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275948#issuecomment-1869797644
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ulrikstrid, the rev name was misspelled before :smile: but now it's fixed
![image](https://github.com/NixOS/nixpkgs/assets/8469822/57846b99-ca3b-4f9b-b6db-0d314bcceef7)

The desktop icons work with this patch for me, although they are quite low res (but that's due to upstream):
![image](https://github.com/NixOS/nixpkgs/assets/8469822/e941c515-5bd3-480e-96bf-4d9b716b3d84)

Also, I removed the following line from `postInstall` https://github.com/NixOS/nixpkgs/blob/64b547c87d1f6accaf7940f939cfd0b40e1758a5/pkgs/os-specific/linux/lenovo-legion/app.nix#L36-L38

since it failed to make the icons appear. Or was there another reason it was there?
