From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crash when a program uses openCL with AMD
Date: Tue, 24 Sep 2024 21:23:03 +0000
Message-ID: <305108.c2372411239@nixpkgs.nixlore.dev>
In-Reply-To: <305108@nixpkgs.nixlore.dev>
References: <305108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305108#issuecomment-2372411239
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i dont know if it's related but `rocmPackages` causes GPU hangs and crashes like on the pictures below  every time any application tries to use HIP or OpenCL
Using `rocmPackages_5` instead of `rocmPackages`/`rocmPackages_6` fixes this

![20240924_212926_50](https://github.com/user-attachments/assets/8a25940a-62dd-4960-bac3-217cecbd588d)
![Screenshot_20240924_211642_Telegram](https://github.com/user-attachments/assets/51660aac-30a0-43f7-a55f-d9860c94f1d8)
