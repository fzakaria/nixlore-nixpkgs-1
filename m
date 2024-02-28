From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spox: init at 0.10.2
Date: Wed, 28 Feb 2024 17:04:14 +0000
Message-ID: <289864.c1969446065@nixpkgs.nixlore.dev>
In-Reply-To: <289864@nixpkgs.nixlore.dev>
References: <289864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289864#issuecomment-1969446065
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently puzzled about how to make this package available for all Python versions, not only 3.11. It appears that NumPy causes this pin, but I'm unsure how to avoid it. Any help is much appreciated!
