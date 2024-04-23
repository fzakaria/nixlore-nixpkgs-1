From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Enable intel-xe-kmd for mesa
Date: Tue, 23 Apr 2024 17:53:42 +0000
Message-ID: <294788.c2073039260@nixpkgs.nixlore.dev>
In-Reply-To: <294788@nixpkgs.nixlore.dev>
References: <294788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294788#issuecomment-2073039260
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa 24.05 is now in unstable, and you can [enable the xe driver using modprobe](https://github.com/philipwilk/nixconf/commit/479a9e9f5dec4bd3244e99e67ce20c1712e96cc1) like I have.
![image](https://github.com/NixOS/nixpkgs/assets/50517631/c93b96ab-9a13-4165-984f-e3187f298370)
