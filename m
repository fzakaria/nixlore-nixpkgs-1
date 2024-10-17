From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: rule for Dygma Defy serial dev
Date: Thu, 17 Oct 2024 16:55:50 +0000
Message-ID: <349215.c2420046721@nixpkgs.nixlore.dev>
In-Reply-To: <349215@nixpkgs.nixlore.dev>
References: <349215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349215#issuecomment-2420046721
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it could be upstreamed, I'm not sure it applies to other distros though, I need it working :D 
The linked issue there seems definitely related. This is the only device `/dev/ttyACM0` that seems accessed by the app and is owned by `root:dialout` with no user access without this rule. 
Note that I have tested opening, configuration and saving settings, I have not tested flashing since there hasn't been any firmware update.
