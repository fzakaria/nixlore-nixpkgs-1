From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware: use mkEnableOption
Date: Sat, 21 Oct 2023 17:29:22 +0000
Message-ID: <262565.c1773871052@nixpkgs.nixlore.dev>
In-Reply-To: <262565@nixpkgs.nixlore.dev>
References: <262565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262565#issuecomment-1773871052
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a particular dislike for `mkEnableOption` because it makes it hard to extend the documentation beyond the canned sentence structure. Granted, we don't use that freedom often, but which of the two phenomena is the problem...
