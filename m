From: "nicolasdumitru" <nicolasdumitru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.kernels.linux_6_14: wifi (hospot) connections fail
Date: Sat, 24 May 2025 08:30:25 +0000
Message-ID: <409858.c2906630407@nixpkgs.nixlore.dev>
In-Reply-To: <409858@nixpkgs.nixlore.dev>
References: <409858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409858#issuecomment-2906630407
X-GitHub-Login: nicolasdumitru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried using the 6.14.8 kernel from NixOS unstable small. Not only does the issue persist, it might actually be even worse than in 6.14.7. I reproduced the bug on my home wifi network last night while doing some really light web browsing and the newer kernel managed to completely cripple my system. You can see the results in the picture below. I am going to wait for 6.14.8 to make it to unstable, but can that make a difference? Maybe I haven't set it up right. I have also started to wonder whether this could be a hardware defect. If 6.14.8 in unstable doesn't fix it, I will consider running Windows 11 for a couple of (dreadful) days to see if I can reproduce the issue. Are there any other ways to rule out hardware defects in this case?

![Image](https://github.com/user-attachments/assets/fbb9b2b3-429d-4427-83d9-cc582f15e4d3)
