From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openraPackages.engines.release: 20230225 -> 20231010
Date: Fri, 20 Oct 2023 15:36:47 +0000
Message-ID: <262121.c1772969147@nixpkgs.nixlore.dev>
In-Reply-To: <262121@nixpkgs.nixlore.dev>
References: <262121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262121#issuecomment-1772969147
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed multiplayer does not work properly. I tried to connect using official build from macOS to server hosted on NixOS, and I got error "Server is running an incompatible version."

I noticed the official build has version string "release-20231010" and the NixOS one has "20231010", maybe this causes the issue?
