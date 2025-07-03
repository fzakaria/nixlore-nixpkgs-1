From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geph5: GUI login fails with "missing field 'obfs_key'" error
Date: Thu, 03 Jul 2025 02:10:29 +0000
Message-ID: <419271.c3030266680@nixpkgs.nixlore.dev>
In-Reply-To: <419271@nixpkgs.nixlore.dev>
References: <419271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419271#issuecomment-3030266680
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, there has been no progress so far.
I now suspect that geph5-client-gui cannot be compiled and used independently because the project's GitHub Action only mentions compiling geph5-client, while the GUI version is typically obtained from [official download links](https://artifacts.geph.io/gnu-latest/geph5-client-gui).
If you compile the project yourself, the resulting geph5-client-gui will lack the aws_lambda feature. If you try to include this feature during compilation, it will prompt a 'missing field obfs_key' error.
I'm not very familiar with Rust, so I can't investigate further. I would be very grateful if someone could explain how to properly compile a functional geph5-client-gui.
