From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: 8.4 -> 8.5
Date: Wed, 13 Dec 2023 08:02:31 +0000
Message-ID: <271141.c1853433977@nixpkgs.nixlore.dev>
In-Reply-To: <271141@nixpkgs.nixlore.dev>
References: <271141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271141#issuecomment-1853433977
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been potential breaking changes in pretty much every single minor Gradle release, so I’m not sure how seriously breaking those actually are 😅 

However, if a backport were to be made, we might want to keep the JDK at 17 in it?
