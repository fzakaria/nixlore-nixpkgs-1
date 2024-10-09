From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waveterm: init at 0.8.7
Date: Wed, 09 Oct 2024 18:45:31 +0000
Message-ID: <345714.c2403064492@nixpkgs.nixlore.dev>
In-Reply-To: <345714@nixpkgs.nixlore.dev>
References: <345714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345714#issuecomment-2403064492
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed we should, but I did not want to block this PR.

@DontEatOreo Another thing, if 7zz [corrupts](https://github.com/NixOS/nixpkgs/pull/330918#issuecomment-2263667006) the macos package, can we just use hdiutil, Official one is closed source, but there is a third party package that implements some functionality (`attach` and `detach` is all we need) 
https://github.com/go-darwin/hdiutil . It is pretty old, could you investigate if this still works?
