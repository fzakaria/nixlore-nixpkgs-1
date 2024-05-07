From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Defining variables with default values in package arguments can lead to problems
Date: Tue, 07 May 2024 19:16:49 +0000
Message-ID: <309892.c2099133248@nixpkgs.nixlore.dev>
In-Reply-To: <309892@nixpkgs.nixlore.dev>
References: <309892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309892#issuecomment-2099133248
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example for when I've encountered this unexpected default populating logic was when taking in an `src` value (it turns out it's also the name of a VCS package)
