From: "Rutgerdj" <Rutgerdj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azuredatastudio: 1.48.1 -> 1.49.0 (fixes hash mismatch)
Date: Sun, 18 Aug 2024 09:33:19 +0000
Message-ID: <334220.c2295194879@nixpkgs.nixlore.dev>
In-Reply-To: <334220@nixpkgs.nixlore.dev>
References: <334220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334220#issuecomment-2295194879
X-GitHub-Login: Rutgerdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the download link always provides the latest version, even when you put in an older version string. 

A few days ago a new version of ADS has been released (`1.49.1`), so this PR doesn't work anymore.

I have asked if there is a way to download a specific build of ADS on the ADS repo: 
https://github.com/microsoft/azuredatastudio/issues/25735#issuecomment-2295193786
