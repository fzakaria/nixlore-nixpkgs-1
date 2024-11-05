From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: clean up temporary directories
Date: Tue, 05 Nov 2024 16:19:37 +0000
Message-ID: <339802.c2457617379@nixpkgs.nixlore.dev>
In-Reply-To: <339802@nixpkgs.nixlore.dev>
References: <339802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339802#issuecomment-2457617379
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once we have a 6.12 LTS kernel which supports file-based mounts for erofs, we can probbaly get rid of this.
