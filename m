From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mozart 2 tk integration seems broken
Date: Tue, 15 Oct 2024 00:38:58 +0000
Message-ID: <348641.c2412592596@nixpkgs.nixlore.dev>
In-Reply-To: <348641@nixpkgs.nixlore.dev>
References: <348641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348641#issuecomment-2412592596
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this on a few older NixPkgs channels, and the bug seems old. Probably a mismatch between Oz and Tk:

- 21.05: Same runtime bug
- 22.05: Fails to build
- 23.05: Same runtime bug
- 24.05: Same runtime bug
