From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sun, 08 Sep 2024 01:10:03 +0000
Message-ID: <331150.c2336502501@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2336502501
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would personally use `substituteInPlace`, and it looks like `BuiltProjectOutputGroup` only occurs once, so you could just replace that.  There are various ways you could make it more robust, but it's likely to be short-lived.

Also, there's not really a natural place to put patch files for individual package overrides.  In a subdir named after the package maybe?
