From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: fix build failure on aarch64-darwin
Date: Tue, 23 Jul 2024 20:26:50 +0000
Message-ID: <329204.c2246250738@nixpkgs.nixlore.dev>
In-Reply-To: <329204@nixpkgs.nixlore.dev>
References: <329204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329204#issuecomment-2246250738
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, I'm confused. How do we have unzip on Linux, but not Darwin? Does our default unpacking logic handle different file types depending on platform? What the fuck
