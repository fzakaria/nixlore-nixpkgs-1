From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope 3.14.23 broken
Date: Fri, 12 Jul 2024 17:49:46 +0000
Message-ID: <326591.c2226089080@nixpkgs.nixlore.dev>
In-Reply-To: <326591@nixpkgs.nixlore.dev>
References: <326591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326591#issuecomment-2226089080
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Agh, seems like adding `gamescope` though the `programs.gamescope.package` was not enough to add `gamescoperreaper` into the path. I solved the issue by adding the package explicitly inside of `environment.systemPackages`.
