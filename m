From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_28: 1.28.11+k3s2 -> 1.28.12+k3s1
Date: Thu, 15 Aug 2024 16:01:43 +0000
Message-ID: <334630.c2291603305@nixpkgs.nixlore.dev>
In-Reply-To: <334630@nixpkgs.nixlore.dev>
References: <334630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334630#issuecomment-2291603305
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix.
The fix commit should precede the package bump to avoid false positives when bisecting.
Then, a rebase to master as usual would be good.
Still, LGTM. (I want to merge this, I just need to reverse the commits.)

I did try doing it myself:
![image](https://github.com/user-attachments/assets/488e7575-fa6c-43f0-b172-9b4768701aed)
