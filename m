From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-XT: 1.2.3 -> 1.3.1
Date: Tue, 05 Mar 2024 18:27:02 +0000
Message-ID: <286967.c1979386868@nixpkgs.nixlore.dev>
In-Reply-To: <286967@nixpkgs.nixlore.dev>
References: <286967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286967#issuecomment-1979386868
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jansol same error here, just reported https://github.com/NixOS/nixpkgs/issues/293558

This often arrives when `leaveDotGit = true;` is used, as this does not preserves the hash: https://github.com/NixOS/nixpkgs/issues/8567
