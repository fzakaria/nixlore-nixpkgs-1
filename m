From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Emulator not working on NixOS unstable
Date: Fri, 12 Apr 2024 09:09:08 +0000
Message-ID: <267176.c2051356838@nixpkgs.nixlore.dev>
In-Reply-To: <267176@nixpkgs.nixlore.dev>
References: <267176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267176#issuecomment-2051356838
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShreyBana steam-run not going to work anymore, but it should work from android-studio, you can also use terminal from inside android-studio to run `./emulator -list-avds`

as for that PR 
it's in master but not yet in unstable 

you can track progress here https://nixpk.gs/pr-tracker.html?pr=303462
