From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] git: 2.46.0 -> 2.47.0
Date: Tue, 08 Oct 2024 14:21:39 +0000
Message-ID: <347274.c2399997428@nixpkgs.nixlore.dev>
In-Reply-To: <347274@nixpkgs.nixlore.dev>
References: <347274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347274#issuecomment-2399997428
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have targeted staging from the start. Didn't know there would be so many rebuilds.
There is a conflict for dhcpcd between https://github.com/NixOS/nixpkgs/commit/611b1d53b74a621d9ccafc7529badabef8a4b4ec and https://github.com/NixOS/nixpkgs/commit/234b7541be87635c14c358c7a254633f5d9e3af4 .
I'm guessing I should resolve the conflict with the [staging one](https://github.com/NixOS/nixpkgs/commit/234b7541be87635c14c358c7a254633f5d9e3af4), right?
