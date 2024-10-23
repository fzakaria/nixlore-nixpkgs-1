From: "Steffen70" <Steffen70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue: dart run build_runner Cannot Find Flutter SDK in Nixpkgs
Date: Wed, 23 Oct 2024 14:57:43 +0000
Message-ID: <350726.c2432519197@nixpkgs.nixlore.dev>
In-Reply-To: <350726@nixpkgs.nixlore.dev>
References: <350726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350726#issuecomment-2432519197
X-GitHub-Login: Steffen70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a seemingly related issue here: [#322871](https://github.com/NixOS/nixpkgs/issues/322871).

After reviewing it, I tried adding `FLUTTER_ROOT` in the shell hook, and now both `dart run` and `flutter pub run` work. However, I still get the same `InvalidType` error when running the build (screenshot attached).

Could you please help investigate this?

Notify maintainers:
@babariviere  
@ericdallo  
@mkg20001  
@RossComputerGuy  
@FlafyDev  
@hacker1024  

![image](https://github.com/user-attachments/assets/8c3800d7-5488-4490-b027-50abc2c771bd)
