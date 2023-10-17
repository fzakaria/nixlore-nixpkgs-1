From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erofs-utils: fix filesystem corruption issues
Date: Tue, 17 Oct 2023 15:48:52 +0000
Message-ID: <261661.c1766697013@nixpkgs.nixlore.dev>
In-Reply-To: <261661@nixpkgs.nixlore.dev>
References: <261661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261661#issuecomment-1766697013
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build erofs-utils
@ofborg test non-default-filesystems.erofs
