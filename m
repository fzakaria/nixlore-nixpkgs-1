From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: 0.7.0 -> 0.8.0
Date: Sat, 18 Nov 2023 11:20:33 +0000
Message-ID: <267874.c1817481160@nixpkgs.nixlore.dev>
In-Reply-To: <267874@nixpkgs.nixlore.dev>
References: <267874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267874#issuecomment-1817481160
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I do have it enabled. When I disable it it works as expected. When I enable systray it shows up as empty space (i.e. occupied, clicks work, but no icon visible) . I wonder if this is because the new version I installed it using nix-env (instead of system-wide flake). I'd need to test this theory in a bit.

I'd say that's it. Tray icons and friends never work for me unless the software's installed properly. This is mine, running 0.7.0:
![image](https://github.com/NixOS/nixpkgs/assets/4423262/a6c73f91-5137-4d06-a16f-030169495e90)
