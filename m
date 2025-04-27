From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epsonscan2: Can't connect to network printer
Date: Sun, 27 Apr 2025 13:09:02 +0000
Message-ID: <402273.c2833451991@nixpkgs.nixlore.dev>
In-Reply-To: <402273@nixpkgs.nixlore.dev>
References: <402273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402273#issuecomment-2833451991
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you enabled the non-free plugins?

```
(pkgs.epsonscan2.override { withNonFreePlugins = true; })
```
