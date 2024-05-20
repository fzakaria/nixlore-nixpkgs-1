From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bend
Date: Mon, 20 May 2024 03:46:34 +0000
Message-ID: <312527.c2119608467@nixpkgs.nixlore.dev>
In-Reply-To: <312527@nixpkgs.nixlore.dev>
References: <312527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312527#issuecomment-2119608467
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error is caused by hvm being out of date. The version of hvm in nixpkgs is 1.0.9, but bend needs version 2.
