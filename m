From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get better content addressed store support into OCI image spec
Date: Fri, 07 Feb 2025 12:21:58 +0000
Message-ID: <374288.c2642777992@nixpkgs.nixlore.dev>
In-Reply-To: <374288@nixpkgs.nixlore.dev>
References: <374288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374288#issuecomment-2642777992
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually think their erofs-metadata-image basically *is* the mounts stanza you propose.     It's a big map from file paths to blobs
