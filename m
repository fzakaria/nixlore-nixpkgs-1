From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] Build failure: coreutils (shred test failure on bcachefs)
Date: Wed, 22 May 2024 15:37:33 +0000
Message-ID: <313700.c2125106908@nixpkgs.nixlore.dev>
In-Reply-To: <313700@nixpkgs.nixlore.dev>
References: <313700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313700#issuecomment-2125106908
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Coreutils` have been failing for me on staging after the `9.5` upgrade(#299945), not sure why because master is on 9.5 too. @dasJ might wanna take a look here. 

I could not even build `meson` locally for #303416, finally someone referenced the same problem.
