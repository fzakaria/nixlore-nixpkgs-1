From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `image.repart`: btrfs filesystems have wrong file owners and permissions
Date: Sat, 01 Feb 2025 16:51:53 +0000
Message-ID: <361903.c2629025105@nixpkgs.nixlore.dev>
In-Reply-To: <361903@nixpkgs.nixlore.dev>
References: <361903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361903#issuecomment-2629025105
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if I understand his correctly, we just need to re-add the unshare call?
