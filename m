From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] threema-desktop: 1.2.31 -> 1.2.41, build from source
Date: Tue, 23 Apr 2024 12:51:35 +0000
Message-ID: <302578.c2072219096@nixpkgs.nixlore.dev>
In-Reply-To: <302578@nixpkgs.nixlore.dev>
References: <302578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302578#issuecomment-2072219096
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you potentially update the version?

If you mean updating `threema-web` to 2.5.4, the problem is that the Electron component (1.2.41) is expecting version 2.5.3. If I update the version, Threema throws a fatal error expecting a non-existent path.
