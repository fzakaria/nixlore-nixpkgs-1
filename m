From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SVP broken by mpv 0.37.0's vf-del removal
Date: Wed, 13 Mar 2024 01:37:24 +0000
Message-ID: <295429.c1993029781@nixpkgs.nixlore.dev>
In-Reply-To: <295429@nixpkgs.nixlore.dev>
References: <295429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295429#issuecomment-1993029781
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your investigation! Indeed it looks like modifying mpv to add the option back is the best way. Based on the diff on your fork, the change seems small enough for us to maintain. On the other hand, patching SVP is impossible due to its tamper protection.
