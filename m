From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.nginx: fix build
Date: Thu, 13 Jun 2024 14:45:21 +0000
Message-ID: <313836.c2165888255@nixpkgs.nixlore.dev>
In-Reply-To: <313836@nixpkgs.nixlore.dev>
References: <313836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313836#issuecomment-2165888255
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Glad to see that we choose a churn friendly solution 😄
> 
> Hi Sandro, As always, nice to see you here. Thanks for the reference. I'm not sure what you mean by that. I didn't have a better solution at the time. I proposed what I found to be working. I understand that it might not be a perfect solution. But I don't have perfection information. I don't really know C/C++ well [haven't programmed in that]. So I'm not comfortable in fixing at upstream level. Also, time is limited, and there's priorities too. It's just too much to be done. There is also an information imbalance between different people. Sometimes people say something like that is obvious, while that isn't for others. Anyway, if someone has a better solution, I'm all for it. Thanks for your understanding.

I don't think he meant to criticize your approach, but instead was a bit disgruntled that his pull request was rejected. I would have probably fixed it in the same way. `-Werror` is better left to the projects itself, that can pin point a specific compiler version. However in distributions, you want to be able to upgrade compilers without having to patch half the ecosystem.
