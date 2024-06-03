From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.05 creates a new letsencrypt account and breaks CAA
Date: Mon, 03 Jun 2024 08:08:16 +0000
Message-ID: <316608.c2144541555@nixpkgs.nixlore.dev>
In-Reply-To: <316608@nixpkgs.nixlore.dev>
References: <316608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316608#issuecomment-2144541555
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's really bad is neither @NixOS/acme got highlighted on the issue, nor did the release note update happen. This currently is a tire fire for everyone switching to it, either having them run into rate limits or having to update CAA records (after they notice, at all).
