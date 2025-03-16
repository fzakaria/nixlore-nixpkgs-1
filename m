From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/userborn: starts to late for systemd-oomd
Date: Sun, 16 Mar 2025 23:31:46 +0000
Message-ID: <383179.c2727714615@nixpkgs.nixlore.dev>
In-Reply-To: <383179@nixpkgs.nixlore.dev>
References: <383179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383179#issuecomment-2727714615
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't think there's anything to do here.

You also see in the logs that oomd is restarted later and seemingly just works after userborn has run. 

I think this is just designed to be restarted instead of strictly ordered.
