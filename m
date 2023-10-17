From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erofs-utils: fix filesystem corruption issues
Date: Tue, 17 Oct 2023 18:05:58 +0000
Message-ID: <261661.c1766911631@nixpkgs.nixlore.dev>
In-Reply-To: <261661@nixpkgs.nixlore.dev>
References: <261661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261661#issuecomment-1766911631
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka This seems like a different issue though. In your log the device containing nix-store doesn't pop up and can't be mounted. This PR fixes an issue where erofs-utils generates broken filesystem images.
