From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unbundle vendored libraries
Date: Fri, 03 Jan 2025 09:11:45 +0000
Message-ID: <370353.c2568906476@nixpkgs.nixlore.dev>
In-Reply-To: <370353@nixpkgs.nixlore.dev>
References: <370353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370353#issuecomment-2568906476
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we kind of just have to set `knownVulnerabilities` while working with upstream to get a proper way of using system libraries here (linking directly to them, doing bindgen at build time based on system headers rather than checking in the output, etc.). (Ideally upstream would also update their vendored copies too, of course…)

I don't think setting `knownVulnerabilities` is necessary here unless unbundling the included libraries stops working for some reason, but I definitely think someone needs to work upstream to link with system libraries like other Rust packages do. It is just not going to be me because I barely know Rust.
