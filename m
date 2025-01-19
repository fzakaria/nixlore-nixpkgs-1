From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init-script-builder fix build
Date: Sun, 19 Jan 2025 21:46:35 +0000
Message-ID: <375160.c2601033619@nixpkgs.nixlore.dev>
In-Reply-To: <375160@nixpkgs.nixlore.dev>
References: <375160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375160#issuecomment-2601033619
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I pinged you, because your treewide refactor broke the build of the init-script builder. This is because there has always been some dead parts of the script with unreplaced variables, and through your refactor they have become an error.
I doubt there is anyone else who "has knowledge" about this file, since it hasn't been touched much in the last ten years.
