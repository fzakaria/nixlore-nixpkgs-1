From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsflash: 3.1.6 -> 3.2.0
Date: Fri, 03 May 2024 17:46:59 +0000
Message-ID: <299291.c2093489173@nixpkgs.nixlore.dev>
In-Reply-To: <299291@nixpkgs.nixlore.dev>
References: <299291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299291#issuecomment-2093489173
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed that the version in the about dialog was listed as 0.0.0, so I also added a patch to hardcode the version from nixpkgs:

Before           |  After
------------------|--------------------------
![image](https://github.com/NixOS/nixpkgs/assets/382041/3e5d825a-68cf-4a37-acd9-4baaa85b2f94)  |  ![image](https://github.com/NixOS/nixpkgs/assets/382041/35597826-a930-47f5-93a4-bdf6b82c7368)

It looks like we missed this in the update to 3.0.0: https://gitlab.com/news-flash/news_flash_gtk/-/commit/26bf40e4312c09db975872efd98ee9439ce3c3c5#0cc1139e3347f573ae1feee5b73dbc8a8a21fcfa_4_3

The CI for newsflash uses sed to update this: https://gitlab.com/news-flash/news_flash_gtk/-/commit/26bf40e4312c09db975872efd98ee9439ce3c3c5#587d266bb27a4dc3022bbed44dfa19849df3044c_17_55
