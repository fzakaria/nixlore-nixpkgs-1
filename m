From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Added update script
Date: Sat, 09 Dec 2023 17:12:57 +0000
Message-ID: <272645.c1848584971@nixpkgs.nixlore.dev>
In-Reply-To: <272645@nixpkgs.nixlore.dev>
References: <272645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272645#issuecomment-1848584971
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to leave comment on the changes, so I am writing it here. 

Line 20 of the script should be aarch64 update I believe. 

Also could you let me know what is the use case of `nix-update` over just replacing with `sed` so that I can leverage the same in future scripts, and how does it work with the bot auto-updating ?
