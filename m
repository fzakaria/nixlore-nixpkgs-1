From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: MuJoCo Python bindings
Date: Sun, 29 Oct 2023 19:42:08 +0000
Message-ID: <262698.c1784206909@nixpkgs.nixlore.dev>
In-Reply-To: <262698@nixpkgs.nixlore.dev>
References: <262698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262698#issuecomment-1784206909
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@traversaro, I am working on an initial packaging with your system-wide dependency patches for MuJoCo. Thanks for those. I've reached as far as SdfLib currently and saw you did some CMake work there too. Is [your `conda` branch](https://github.com/traversaro/SdfLib/tree/conda) up-to-date, and are there any gotchas I should consider before looking into it?
