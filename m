From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: clean up wrapper, add options and format
Date: Fri, 21 Jun 2024 20:13:11 +0000
Message-ID: <321076.c2183390569@nixpkgs.nixlore.dev>
In-Reply-To: <321076@nixpkgs.nixlore.dev>
References: <321076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321076#issuecomment-2183390569
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mind removing `withRuntimeDeps` if its usefulness is limited, but I prefer to keep `file` as a non-optional dependency since that's what upstream considers it.
