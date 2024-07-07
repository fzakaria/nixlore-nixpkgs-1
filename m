From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Defining variables with default values in package arguments can lead to problems
Date: Sun, 07 Jul 2024 13:25:46 +0000
Message-ID: <309892.c2212450259@nixpkgs.nixlore.dev>
In-Reply-To: <309892@nixpkgs.nixlore.dev>
References: <309892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309892#issuecomment-2212450259
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I extended the docs for pkgs/by-name to discourage being more fancy than simple `enable*` booleans for customization (other than package inputs without defaults) in https://github.com/NixOS/nixpkgs/pull/325262.
