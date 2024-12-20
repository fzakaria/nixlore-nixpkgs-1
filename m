From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python313Packages.twisted: fix aarch64-darwin
Date: Fri, 20 Dec 2024 22:34:06 +0000
Message-ID: <366737.c2557840757@nixpkgs.nixlore.dev>
In-Reply-To: <366737@nixpkgs.nixlore.dev>
References: <366737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366737#issuecomment-2557840757
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg builds are wrong. only touches aarch64-darwin and rebuilds ~700 packages which are currently broken.
