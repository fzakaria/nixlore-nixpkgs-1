From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: desktopToDarwinBundle: 16x and 32x app icons are broken
Date: Fri, 22 Nov 2024 17:55:40 +0000
Message-ID: <358210.c2494431114@nixpkgs.nixlore.dev>
In-Reply-To: <358210@nixpkgs.nixlore.dev>
References: <358210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358210#issuecomment-2494431114
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue happens because PNG is used for the `icp4` and `icp5` icons. 

https://en.wikipedia.org/wiki/Apple_Icon_Image_format#Icon_types 
![image](https://github.com/user-attachments/assets/b667f786-4c8c-4bd7-ac29-7aad40c2f265)
