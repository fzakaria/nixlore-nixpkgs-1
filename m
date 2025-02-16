From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: revert to electron_33
Date: Sun, 16 Feb 2025 06:31:55 +0000
Message-ID: <380991.c2661278023@nixpkgs.nixlore.dev>
In-Reply-To: <380991@nixpkgs.nixlore.dev>
References: <380991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380991#issuecomment-2661278023
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparently there is a degradation on `electron-bin` (all versions) that makes screenshare unusable (not arm64 only), at least with Vesktop, using a `-source` build of any version fixes the issue
