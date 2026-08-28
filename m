From: "RTSAjwad" <RTSAjwad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope and Steam: Module <PATH> without build-id
Date: Fri, 28 Aug 2026 03:24:55 +0000
Message-ID: <351180.c5448011641@nixpkgs.nixlore.dev>
In-Reply-To: <351180@nixpkgs.nixlore.dev>
References: <351180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351180#issuecomment-5448011641
X-GitHub-Login: RTSAjwad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My gamescope wasn't working and I had the same build id errors but the issue resolved once I added the libxcb package like mentioned in this issue. Considering this issue is two years old and the issue and solution are the same, either this has not been fixed in NixOS or there has been some sort of regression. Solution is here at least but it took a lot of digging.
