From: "dweee" <dweee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] sddm hangs on boot with message `Started session c1 of User sddm`
Date: Sat, 01 Mar 2025 10:35:28 +0000
Message-ID: <385679.c2692131224@nixpkgs.nixlore.dev>
In-Reply-To: <385679@nixpkgs.nixlore.dev>
References: <385679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385679#issuecomment-2692131224
X-GitHub-Login: dweee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having this issue, @purepani @rollschild do you by chance have AMD GPUs or kmscon enabled or running different kernels? I recall also switching to qt6 versions of KDE applications recently but unfortunately after using NixOS for a while, I still don't git track my config properly 🫥

It shouldn't be caused by a kernel update since my two latest generations are from 2025-02-25 and 2025-02-24 and both on 6.13.4 with a previous nixpkgs version which should rule out the kernel version being an issue in my case, although they are custom builds of the kernel for my machines.
