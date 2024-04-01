From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Mon, 01 Apr 2024 11:50:26 +0000
Message-ID: <300055.c2029639889@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2029639889
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess for why there isn't a simple way to downgrade is because the packages have to be rebuilt to depend on the older version.

![image](https://github.com/NixOS/nixpkgs/assets/17243347/d836c3d4-583f-40d2-8d5b-b34a2c932296)

As you can see from the PR mentioned above where xz got downgraded it's over 5k rebuilds - so yeah that's not doable (and thing might break on the way) for the normal-user. 🙏🏻
