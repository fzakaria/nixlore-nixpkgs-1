From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Tue, 24 Sep 2024 19:48:18 +0000
Message-ID: <339384.c2372238066@nixpkgs.nixlore.dev>
In-Reply-To: <339384@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#issuecomment-2372238066
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn’t force anyone to use systemPackages. That’s only necessary if one needs the polkit features. It’s nothing unique to Bitwarden, either, but applicable to any package requiring polkit or other similar privileged access.
