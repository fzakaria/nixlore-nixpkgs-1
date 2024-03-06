From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: apparmor.d
Date: Wed, 06 Mar 2024 19:06:51 +0000
Message-ID: <293754.c1981589725@nixpkgs.nixlore.dev>
In-Reply-To: <293754@nixpkgs.nixlore.dev>
References: <293754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293754#issuecomment-1981589725
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a cursory look at this project, and it seems that it still relies on FHS. I don't know if it can be solved by mass replacement, but I tend not to.

For example, [aspell rule](https://github.com/roddhjav/apparmor.d/blob/main/apparmor.d/profiles-a-f/aspell#L19) has /usr/share/aspell and /usr/lib/aspell in it.
