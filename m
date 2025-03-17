From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/userborn: starts to late for systemd-oomd
Date: Mon, 17 Mar 2025 10:42:32 +0000
Message-ID: <383179.c2729028492@nixpkgs.nixlore.dev>
In-Reply-To: <383179@nixpkgs.nixlore.dev>
References: <383179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383179#issuecomment-2729028492
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked around upstream and this was fixed in https://github.com/systemd/systemd/pull/35712
When the next systemd version hits Nixpkgs, you won't see this error anymore.
