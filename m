From: "sleyfuse" <sleyfuse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: Does not work with lutris
Date: Thu, 21 Mar 2024 14:18:12 +0000
Message-ID: <292620.c2012419834@nixpkgs.nixlore.dev>
In-Reply-To: <292620@nixpkgs.nixlore.dev>
References: <292620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292620#issuecomment-2012419834
X-GitHub-Login: sleyfuse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try just adding —cap-add sys_nice I think it was however that didn’t resolve the issue so I just added all the capabilities. It’s just an issue with using bubblewrap for lutris that you don’t have the necessary permissions in the namespace. I also initially tried overriding the bwrap executable used in the module with a wrapped one (tried setuid and just set cap) but that didn’t work.
