From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: run0 doesn't set envvars from PAM (like doas)
Date: Wed, 16 Oct 2024 16:03:11 +0000
Message-ID: <347697.c2417270964@nixpkgs.nixlore.dev>
In-Reply-To: <347697@nixpkgs.nixlore.dev>
References: <347697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347697#issuecomment-2417270964
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't find the place yet where systemd keeps that list around, but I assume propagating that env variable too might be something upstreamable.
