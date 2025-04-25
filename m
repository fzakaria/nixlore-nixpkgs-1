From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: add darwin building to package
Date: Fri, 25 Apr 2025 07:03:32 +0000
Message-ID: <400148.c2829547304@nixpkgs.nixlore.dev>
In-Reply-To: <400148@nixpkgs.nixlore.dev>
References: <400148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400148#issuecomment-2829547304
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/user-attachments/assets/a4dabe0f-1b24-4208-8d13-81d38f0a2d09)

I get this pop-up related to the keychain and the chromium safe store when open the app for the first time. I was thinking that this might have to do with adding a --password-store flag which would require me to make a wrapper. However, this made me question if this is the best way to build the package for Darwin. I wonder if any of the maintainers have any ideas.
