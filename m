From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waveterm: init at 0.8.7
Date: Tue, 01 Oct 2024 19:00:56 +0000
Message-ID: <345714.r2341165310@nixpkgs.nixlore.dev>
In-Reply-To: <345714@nixpkgs.nixlore.dev>
References: <345714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345714#pullrequestreview-2341165310
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall looks good except for the few nits above. I'll try a build once those are fixed. 

For darwin CC @DontEatOreo for checking if it builds but I am afraid to use the package on Darwin we might need to do https://github.com/NixOS/nixpkgs/pull/330918#issuecomment-2266051274

Note: as of now all CI passes (darwin and linux)
