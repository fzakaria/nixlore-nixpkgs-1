From: "rafameou" <rafameou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.oxygen: fix build
Date: Fri, 01 Mar 2024 01:23:41 +0000
Message-ID: <292377.c1972275158@nixpkgs.nixlore.dev>
In-Reply-To: <292377@nixpkgs.nixlore.dev>
References: <292377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292377#issuecomment-1972275158
X-GitHub-Login: rafameou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I had left my computer building it and after fixing some oopsies I did on the original commit (sorry for commit spamming by the way), it seems to work fine both on QT5 and QT6 apps.

![image](https://github.com/NixOS/nixpkgs/assets/26395874/8a0bbfc8-ed37-4fe9-bb47-84c1423bacb6)

For some reason it compiles 2 .so files, one named oxygen5 and other named oxygen6, however both QT5 and QT6 only work with oxygen6, QT5 seems to ignore completely oxygen5(.)so.
